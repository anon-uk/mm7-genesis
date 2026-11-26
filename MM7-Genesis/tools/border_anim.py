#!/usr/bin/env python3
"""Border animation: per-stage recipes that turn a border strip into N frames.

Every effect only re-uses colors already in the border's palette, so the
animation keeps working once borders share the stage's palette line.
Frames are uploaded to VRAM by DMA every RATE vblanks.

Primitives (strip = list of rows of palette indices 1..15):
  scroll(x0, x1, dy)       columns x0..x1 slide down dy px per frame (wraps)
  glint(pred, width)       a diagonal shine band sweeps down; matching pixels brighten
  chase(pred, group)       lights matching pred light up in sequence, bottom to top
  blink(pred)              lights matching pred pulse bright / dim
  sparkle(pred, n)         n random bright twinkles on matching pixels
"""
import colorsys, random

def lum(c): return 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2]

def hsv(c): return colorsys.rgb_to_hsv(*(v / 7 for v in c))

class Ctx:
    def __init__(self, pal9, strip, tall):
        self.pal = [(0, 0, 0)] + list(pal9)
        self.strip, self.tall = strip, tall
        n = len(self.pal)
        def step(i, up):
            h, s, v = hsv(self.pal[i]); L = lum(self.pal[i])
            best = None
            for j in range(1, n):
                Lj = lum(self.pal[j])
                if (Lj <= L + 0.4) if up else (Lj >= L - 0.4): continue
                hj, sj, vj = hsv(self.pal[j])
                dh = min(abs(h - hj), 1 - abs(h - hj)) if s > 0.15 and sj > 0.15 else 0
                d = dh * 6 + abs(s - sj) * 2 + abs(Lj - L) * 0.25
                if best is None or d < best[0]: best = (d, j)
            return best[1] if best else i
        self.up = [0] + [step(i, True) for i in range(1, n)]
        self.down = [0] + [step(i, False) for i in range(1, n)]

    # color predicates
    def warm(self, i):   # orange / yellow / red lights
        h, s, v = hsv(self.pal[i]); return s > 0.45 and v > 0.55 and (h < 0.17 or h > 0.93)
    def bright(self, i): return lum(self.pal[i]) > 4.6
    def blue(self, i):
        h, s, v = hsv(self.pal[i]); return s > 0.35 and 0.5 < h < 0.72 and v > 0.5
    def gold(self, i):
        h, s, v = hsv(self.pal[i]); return s > 0.35 and 0.08 < h < 0.18 and v > 0.5
    def pink(self, i):
        h, s, v = hsv(self.pal[i]); return s > 0.2 and (h > 0.85 or h < 0.03) and v > 0.5
    def metal(self, i):  # anything not near-black: shine over everything
        return lum(self.pal[i]) > 1.2
    def red_or_blue(self, i): return self.blue(i) or self.warm(i)
    def any(self, i): return True
    def lightish(self, i):   # light shades, excluding the very lightest
        ranked = sorted(range(1, len(self.pal)), key=lambda j: -lum(self.pal[j]))
        return i in ranked[1:5]
    def lightest(self, i):   # the border's two lightest colors
        ranked = sorted(range(1, len(self.pal)), key=lambda j: -lum(self.pal[j]))
        return i in ranked[:2]
    def orb(self, i):    # saturated red or blue only (not copper/orange)
        h, s, v = hsv(self.pal[i])
        return s > 0.55 and v > 0.45 and (h > 0.97 or h < 0.02 or 0.52 < h < 0.7)

def render(ctx, op, f, nframes, rnd):
    """One effect at step f (0..nframes-1). Effects are subtle: at most one shade brighter."""
    tall = ctx.tall
    out = [row[:] for row in ctx.strip]
    kind = op[0]
    if kind == "scroll":                       # 1 px per step, nframes == art period
        _, x0, x1 = op
        for y in range(tall):
            out[y][x0:x1 + 1] = ctx.strip[(y - f) % tall][x0:x1 + 1]
    elif kind == "glint":                      # narrow diagonal shine, 2 px per step
        _, pred, width = op
        pos = f * 2
        for y in range(tall):
            for x in range(28):
                if (y - pos + x // 2) % tall < width and pred(ctx, out[y][x]):
                    out[y][x] = ctx.up[out[y][x]]
    elif kind == "chase":                      # one group of lights lit at a time
        _, pred, group = op
        for y in range(tall):
            if ((tall - 1 - y) // group) % nframes == f:
                for x in range(28):
                    if pred(ctx, out[y][x]): out[y][x] = ctx.up[out[y][x]]
    elif kind == "blink":                      # frame 1 = lit, frame 0 = normal
        _, pred = op
        if f == 1:
            for y in range(tall):
                for x in range(28):
                    if pred(ctx, out[y][x]): out[y][x] = ctx.up[out[y][x]]
    elif kind == "sparkle":                    # a few single-pixel twinkles
        _, pred, n = op
        top = max(range(1, len(ctx.pal)), key=lambda j: lum(ctx.pal[j]))
        k = 0
        for _ in range(n * 20):
            x, y = rnd.randrange(28), rnd.randrange(tall)
            if pred(ctx, out[y][x]):
                out[y][x] = top; k += 1
                if k >= n: break
    return out

def W(fn): return lambda ctx, i: fn(ctx, i)

# effect, vblanks per step.  Sequences add rests so effects feel calm.
RECIPES = {
    "intro":    (("glint", W(Ctx.metal), 3), 4),
    "freeze":   (("sparkle", W(Ctx.lightish), 3), 12),
    "cloud":    (("chase", W(Ctx.gold), 1), 8),
    "junk":     (("scroll", 0, 27), 6),
    "turbo":    (("glint", W(Ctx.metal), 3), 4),
    "slash":    (("scroll", "water", None), 4),
    "shade":    (("glint", W(Ctx.gold), 3), 5),
    "burst":    (("blink", W(Ctx.orb)), 10),
    "spring":   (("chase", W(Ctx.pink), 12), 10),
    "museum":   (("blink", W(Ctx.blue)), 14),
    "wily1":    (("glint", W(Ctx.metal), 3), 4),
    "wily2":    (("chase", W(Ctx.warm), 6), 8),
    "wily3":    (("glint", W(Ctx.metal), 3), 4),
    "wily4":    (("glint", W(Ctx.any), 3), 5),
    "select":   (("glint", W(Ctx.metal), 3), 4),
    "password": (("chase", W(Ctx.lightest), 8), 10),
}

def water_columns(ctx):
    """Columns (x 0-27) dominated by blue: the waterfall part of Slash's strip."""
    cols = [x for x in range(28) if sum(ctx.blue(r[x]) or hsv(ctx.pal[r[x]])[0] > 0.55 for r in ctx.strip) > ctx.tall * 0.6]
    return (min(cols), max(cols)) if cols else (0, 27)

def animate(name, pal9, strip, tall):
    """Returns (unique_frames, sequence, rate). sequence = frame index per step."""
    op, rate = RECIPES[name]
    ctx = Ctx(pal9, strip, tall)
    rnd = random.Random(1)
    kind = op[0]
    if kind == "scroll":
        if op[1] == "water": x0, x1 = water_columns(ctx)
        else: x0, x1 = op[1], op[2]
        op = ("scroll", x0, x1); n = tall
        seq = list(range(n))
    elif kind == "glint":
        n = tall // 2
        seq = list(range(n)) + [n] * max(n, 24)       # sweep, then rest on the plain strip
    elif kind == "chase":
        groups = (tall + op[2] - 1) // op[2]
        n = max(2, min(groups, 8))
        seq = list(range(n)) + [n] * 2
    elif kind == "blink":
        n = 2
        seq = [0] * 5 + [1] * 2 + [0] * 3 + [1] * 2   # soft double pulse, then rest
        return [render(ctx, op, f, 2, rnd) for f in range(2)], seq, rate
    elif kind == "sparkle":
        n = 6
        seq = [0, 6, 1, 6, 6, 2, 6, 3, 6, 6, 4, 6, 5, 6, 6]
    frames = [render(ctx, op, f, n, rnd) for f in range(n)]
    frames.append([row[:] for row in strip])        # index n: the plain strip
    # drop duplicate frames, remap the sequence
    uniq, remap = [], {}
    for i, fr in enumerate(frames):
        key = tuple(tuple(r) for r in fr)
        for j, u in enumerate(uniq):
            if u[0] == key: remap[i] = j; break
        else:
            remap[i] = len(uniq); uniq.append((key, fr))
    return [u[1] for u in uniq], [remap[i] for i in seq if i in remap], rate
