/* mdrun: headless libretro frontend for testing Genesis builds.
 *
 * mdrun <core.dylib> <rom.bin> [options]
 *   -f N           run N frames (default 120)
 *   -p out.png     save the final frame as PNG
 *   -r out.bin     dump 68k work RAM (64 KB)
 *   -s out.bin     dump cartridge SRAM
 *   -i script      input script; each line: "<first>-<last> BUTTONS"
 *                  BUTTONS: U D L R = d-pad; lowercase = libretro pad buttons
 *                  b a y x l r s(start) e(select). Genesis: A=y B=b C=a.
 *   -shot N:file   also save frame N as PNG (repeatable)
 *   -ramfull file  append the whole work RAM (raw core layout) every frame
 *   -every N dir   dump dir/fNNNNN.vram + .ram every N frames (raw core layout)
 *   -load file     load a savestate before running
 *   -save file     write a savestate after running
 */
#include <dlfcn.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <zlib.h>
#include "src/gpgx/libretro/libretro-common/include/libretro.h"

static unsigned fb_w, fb_h; static uint16_t *fb; static size_t fb_pitch;
static enum retro_pixel_format pixfmt = RETRO_PIXEL_FORMAT_0RGB1555;
static char sysdir[1024];

static char opt_key[32][64], opt_val[32][64]; static int nopts;   /* -opt key=value core options */
struct poke { int a, b; unsigned addr, val; };
static struct poke pokes[64]; static int npokes;
struct span { int a, b; unsigned mask; int rel; };
static int trig_addr = -1, trig_val, trig_frame = -1, trig_n, trig_k, trig_a[8], trig_v[8];
static int tick_addr = -1, tick_count, tick_last = -1;   /* -ticks ADDR: -i2 spans count game ticks */   /* -trigger: -i2 spans count from here */
static struct span spans[4096]; static int nspans;

/* GPGX maps retro Y = Genesis A, retro B = Genesis B, retro A = Genesis C. */
static int btn_id(char c) {
	switch (c) {
	case 'U': return RETRO_DEVICE_ID_JOYPAD_UP;    case 'D': return RETRO_DEVICE_ID_JOYPAD_DOWN;
	case 'L': return RETRO_DEVICE_ID_JOYPAD_LEFT;  case 'R': return RETRO_DEVICE_ID_JOYPAD_RIGHT;
	case 'b': return RETRO_DEVICE_ID_JOYPAD_B;     case 'a': return RETRO_DEVICE_ID_JOYPAD_A;
	case 'y': return RETRO_DEVICE_ID_JOYPAD_Y;     case 'x': return RETRO_DEVICE_ID_JOYPAD_X;
	case 'l': return RETRO_DEVICE_ID_JOYPAD_L;     case 'r': return RETRO_DEVICE_ID_JOYPAD_R;
	case 's': return RETRO_DEVICE_ID_JOYPAD_START; case 'e': return RETRO_DEVICE_ID_JOYPAD_SELECT;
	}
	return -1;
}

static void log_cb(enum retro_log_level l, const char *fmt, ...) {
	if (l < RETRO_LOG_WARN) return;
	va_list ap; va_start(ap, fmt); vfprintf(stderr, fmt, ap); va_end(ap);
}

static bool env_cb(unsigned cmd, void *data) {
	switch (cmd) {
	case RETRO_ENVIRONMENT_SET_PIXEL_FORMAT: pixfmt = *(enum retro_pixel_format *)data; return true;
	case RETRO_ENVIRONMENT_GET_LOG_INTERFACE: ((struct retro_log_callback *)data)->log = log_cb; return true;
	case RETRO_ENVIRONMENT_GET_SYSTEM_DIRECTORY:
	case RETRO_ENVIRONMENT_GET_SAVE_DIRECTORY: *(const char **)data = sysdir; return true;
	case RETRO_ENVIRONMENT_GET_CAN_DUPE: *(bool *)data = true; return true;
	case RETRO_ENVIRONMENT_GET_VARIABLE: {
		struct retro_variable *v = data;
		v->value = NULL;
		for (int k = 0; k < nopts; k++)
			if (!strcmp(v->key, opt_key[k])) { v->value = opt_val[k]; return true; }
		if (!strcmp(v->key, "genesis_plus_gx_system_hw")) v->value = "mega drive / genesis";
		if (!strcmp(v->key, "genesis_plus_gx_region_detect")) v->value = "ntsc-u";
		if (!strcmp(v->key, "genesis_plus_gx_no_sprite_limit")) v->value = "disabled";
		return v->value != NULL;
	}
	}
	return false;
}

static void video_cb(const void *data, unsigned w, unsigned h, size_t pitch) {
	if (!data) return;
	fb_w = w; fb_h = h; fb_pitch = pitch;
	fb = realloc(fb, pitch * h);
	memcpy(fb, data, pitch * h);
}
static FILE *wavf; static uint32_t wav_frames; static int recording = 1, rec_from = 0;
static int cur_frame;
static void wav_write(const int16_t *d, size_t f) {
	if (wavf && cur_frame >= rec_from) { fwrite(d, 4, f, wavf); wav_frames += f; }
}
static void audio_cb(int16_t l, int16_t r) { int16_t d[2] = { l, r }; wav_write(d, 1); }
static size_t audio_batch_cb(const int16_t *d, size_t f) { wav_write(d, f); return f; }
static void poll_cb(void) {}
static int16_t input_cb(unsigned port, unsigned dev, unsigned idx, unsigned id);
static int16_t input_cb(unsigned port, unsigned dev, unsigned idx, unsigned id) {
	(void)idx;
	if (port != 0 || dev != RETRO_DEVICE_JOYPAD) return 0;
	if (id == RETRO_DEVICE_ID_JOYPAD_MASK) {          /* cores that ask for all buttons at once */
		int16_t m = 0;
		for (unsigned b = 0; b < 16; b++) if (input_cb(port, dev, idx, b)) m |= 1 << b;
		return m;
	}
	for (int i = 0; i < nspans; i++) {
		int f = cur_frame;
		if (spans[i].rel) { if (trig_frame < 0) continue; f = tick_addr >= 0 ? tick_count : cur_frame - trig_frame; }
		else if (trig_frame >= 0) continue;          /* absolute (menu) spans stop at the trigger */
		if (f >= spans[i].a && f <= spans[i].b && (spans[i].mask >> id & 1)) return 1;
	}
	return 0;
}

static void png_chunk(FILE *f, const char *t, const uint8_t *d, uint32_t n) {
	uint8_t b[4] = { n >> 24, n >> 16, n >> 8, n };
	fwrite(b, 1, 4, f); fwrite(t, 1, 4, f); if (n) fwrite(d, 1, n, f);
	uint32_t c = crc32(crc32(0, (const uint8_t *)t, 4), d, n);
	uint8_t cb[4] = { c >> 24, c >> 16, c >> 8, c }; fwrite(cb, 1, 4, f);
}

static void save_png(const char *path) {
	if (!fb) { fprintf(stderr, "no frame to save\n"); return; }
	size_t rawn = (size_t)fb_h * (fb_w * 3 + 1);
	uint8_t *raw = malloc(rawn), *p = raw;
	for (unsigned y = 0; y < fb_h; y++) {
		*p++ = 0;
		const uint16_t *row = (const uint16_t *)((const uint8_t *)fb + y * fb_pitch);
		for (unsigned x = 0; x < fb_w; x++) {
			uint16_t px = row[x]; unsigned r, g, b;
			if (pixfmt == RETRO_PIXEL_FORMAT_RGB565) { r = px >> 11 & 31; g = px >> 5 & 63; b = px & 31; g = g * 255 / 63; }
			else { r = px >> 10 & 31; g = px >> 5 & 31; b = px & 31; g = g * 255 / 31; }
			*p++ = r * 255 / 31; *p++ = g; *p++ = b * 255 / 31;
		}
	}
	uLongf zn = compressBound(rawn); uint8_t *z = malloc(zn);
	compress2(z, &zn, raw, rawn, 9);
	FILE *f = fopen(path, "wb");
	fwrite("\x89PNG\r\n\x1a\n", 1, 8, f);
	uint8_t ih[13] = { fb_w >> 24, fb_w >> 16, fb_w >> 8, fb_w, fb_h >> 24, fb_h >> 16, fb_h >> 8, fb_h, 8, 2, 0, 0, 0 };
	png_chunk(f, "IHDR", ih, 13); png_chunk(f, "IDAT", z, zn); png_chunk(f, "IEND", NULL, 0);
	fclose(f); free(raw); free(z);
}

static void dump(const char *path, void *d, size_t n) {
	FILE *f = fopen(path, "wb");
	if (d && n) fwrite(d, 1, n, f);
	fclose(f);
}

static void load_script(const char *path, int rel) {
	FILE *f = fopen(path, "r"); char line[256];
	if (!f) { perror(path); exit(1); }
	while (fgets(line, sizeof line, f) && nspans < 4096) {
		int a, b; char btn[64] = "";
		if (line[0] == '#' || sscanf(line, "%d-%d %63s", &a, &b, btn) < 2) continue;
		unsigned m = 0;
		for (char *c = btn; *c; c++) { int id = btn_id(*c); if (id >= 0) m |= 1u << id; }
		spans[nspans++] = (struct span){ a, b, m, rel };
	}
	fclose(f);
}

#define SYM(name) name = dlsym(h, #name); if (!name) { fprintf(stderr, "missing %s\n", #name); return 1; }

/* the core is identified by its file name only: a checkout path like .../mm7-genesis/... must not make Snes9x look like the Genesis core */
static const char *core_base(const char *p) { const char *b = strrchr(p, '/'); return b ? b + 1 : p; }

int main(int argc, char **argv) {
	if (argc < 3) { fprintf(stderr, "usage: mdrun core rom [-f N] [-p png] [-r ram] [-s sram] [-i script] [-shot N:png]\n"); return 1; }
	int every_n = 0; const char *every_dir = 0; const char *ramfull = 0; const char *fbfull = 0;
	int frames = 120; const char *png = 0, *ramf = 0, *sramf = 0, *loadf = 0, *savef = 0, *vramf = 0, *ramlog = 0, *ramstat = 0;
	int shot_at[512]; const char *shot_file[512]; int nshots = 0;
	for (int i = 3; i + 1 < argc; i += 2) {
		if (!strcmp(argv[i], "-f")) frames = atoi(argv[i + 1]);
		else if (!strcmp(argv[i], "-p")) png = argv[i + 1];
		else if (!strcmp(argv[i], "-r")) ramf = argv[i + 1];
		else if (!strcmp(argv[i], "-s")) sramf = argv[i + 1];
		else if (!strcmp(argv[i], "-v")) vramf = argv[i + 1];   /* video RAM dump (core's native layout) */
		else if (!strcmp(argv[i], "-i")) load_script(argv[i + 1], 0);
		else if (!strcmp(argv[i], "-i2")) load_script(argv[i + 1], 1);   /* frames relative to -trigger */
		else if (!strcmp(argv[i], "-ticks")) sscanf(argv[i + 1], "%x", &tick_addr);
		else if (!strcmp(argv[i], "-trigger")) {   /* ADDR:VAL[,ADDR:VAL...] met in order */
			char *p = argv[i + 1];
			while (*p && trig_n < 8) {
				sscanf(p, "%x:%x", &trig_a[trig_n], &trig_v[trig_n]); trig_n++;
				p = strchr(p, ','); if (!p) break; p++;
			}
			trig_addr = trig_a[0]; trig_val = trig_v[0];
		}
		else if (!strcmp(argv[i], "-poke") && npokes < 64) {
			/* -poke first-last:ADDR:VAL  (hex addr/val, byte into system RAM; SNES WRAM offset) */
			struct poke *p = &pokes[npokes];
			if (sscanf(argv[i + 1], "%d-%d:%x:%x", &p->a, &p->b, &p->addr, &p->val) == 4) npokes++;
		}
		else if (!strcmp(argv[i], "-opt") && nopts < 32) {
			if (sscanf(argv[i + 1], "%63[^=]=%63s", opt_key[nopts], opt_val[nopts]) == 2) nopts++;
		}
		else if (!strcmp(argv[i], "-load")) loadf = argv[i + 1];
		else if (!strcmp(argv[i], "-save")) savef = argv[i + 1];
		else if (!strcmp(argv[i], "-shot") && nshots < 512) {
			char *c = strchr(argv[i + 1], ':'); if (!c) continue;
			shot_at[nshots] = atoi(argv[i + 1]); shot_file[nshots++] = c + 1;
		}
		else if (!strcmp(argv[i], "-ramlog")) ramlog = argv[i + 1];
		else if (!strcmp(argv[i], "-ramfull")) ramfull = argv[i + 1];
		else if (!strcmp(argv[i], "-fbfull")) fbfull = argv[i + 1];   /* every frame: u16 w, u16 h, w*h RGB565 pixels */   /* whole work RAM (raw core layout) every frame */
		else if (!strcmp(argv[i], "-every")) { every_n = atoi(argv[i + 1]); every_dir = argv[i + 2]; i++; }   /* -every N dir: VRAM+RAM every N frames */
		else if (!strcmp(argv[i], "-wav")) { wavf = fopen(argv[i + 1], "wb"); fwrite(calloc(44, 1), 1, 44, wavf); }
		else if (!strcmp(argv[i], "-wavfrom")) rec_from = atoi(argv[i + 1]);
		else if (!strcmp(argv[i], "-ramstat")) ramstat = argv[i + 1];   /* bytes ever != $55 (OR-merged) */   /* append RAM every frame */
	}
	const char *tmp = getenv("TMPDIR"); snprintf(sysdir, sizeof sysdir, "%s", tmp ? tmp : ".");

	void *h = dlopen(argv[1], RTLD_NOW);
	if (!h) { fprintf(stderr, "%s\n", dlerror()); return 1; }
	void (*retro_set_environment)(retro_environment_t); void (*retro_set_video_refresh)(retro_video_refresh_t);
	void (*retro_set_audio_sample)(retro_audio_sample_t); void (*retro_set_audio_sample_batch)(retro_audio_sample_batch_t);
	void (*retro_set_input_poll)(retro_input_poll_t); void (*retro_set_input_state)(retro_input_state_t);
	void (*retro_init)(void); bool (*retro_load_game)(const struct retro_game_info *); void (*retro_run)(void);
	void *(*retro_get_memory_data)(unsigned); size_t (*retro_get_memory_size)(unsigned);
	void (*retro_set_controller_port_device)(unsigned, unsigned);
	SYM(retro_set_environment) SYM(retro_set_video_refresh) SYM(retro_set_audio_sample) SYM(retro_set_audio_sample_batch)
	SYM(retro_set_input_poll) SYM(retro_set_input_state) SYM(retro_init) SYM(retro_load_game) SYM(retro_run)
	SYM(retro_get_memory_data) SYM(retro_get_memory_size) SYM(retro_set_controller_port_device)
	size_t (*retro_serialize_size)(void); bool (*retro_serialize)(void *, size_t);
	bool (*retro_unserialize)(const void *, size_t);
	SYM(retro_serialize_size) SYM(retro_serialize) SYM(retro_unserialize)

	retro_set_environment(env_cb); retro_init();
	retro_set_video_refresh(video_cb); retro_set_audio_sample(audio_cb); retro_set_audio_sample_batch(audio_batch_cb);
	retro_set_input_poll(poll_cb); retro_set_input_state(input_cb);

	FILE *rf = fopen(argv[2], "rb"); if (!rf) { perror(argv[2]); return 1; }
	fseek(rf, 0, SEEK_END); long n = ftell(rf); fseek(rf, 0, SEEK_SET);
	void *rom = malloc(n); fread(rom, 1, n, rf); fclose(rf);
	struct retro_game_info gi = { argv[2], rom, (size_t)n, NULL };
	if (!retro_load_game(&gi)) { fprintf(stderr, "load failed\n"); return 1; }
	retro_set_controller_port_device(0, RETRO_DEVICE_JOYPAD);
	if (loadf) {
		retro_run();   /* some cores need one frame before unserialize */
		FILE *sf = fopen(loadf, "rb"); if (!sf) { perror(loadf); return 1; }
		fseek(sf, 0, SEEK_END); long sn = ftell(sf); fseek(sf, 0, SEEK_SET);
		void *sb = malloc(sn); fread(sb, 1, sn, sf); fclose(sf);
		if (!retro_unserialize(sb, sn)) { fprintf(stderr, "state load failed\n"); return 1; }
		free(sb);
	}

	uint8_t *sysram = retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM);
	size_t sysram_n = retro_get_memory_size(RETRO_MEMORY_SYSTEM_RAM);
	int is_gen = strstr(core_base(argv[1]), "genesis") != NULL;
	for (cur_frame = 0; cur_frame < frames; cur_frame++) {
		sysram = retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM);   /* Snes9x (Linux build) can move work RAM after load: re-fetch every frame */
		if (tick_addr >= 0 && trig_frame >= 0) {      /* count changes of the game's frame counter */
			int v = is_gen ? sysram[(0x8000 + tick_addr) ^ 1] : sysram[tick_addr];
			if (tick_last >= 0 && v != tick_last) tick_count++;
			tick_last = v;
		}
		if (trig_addr >= 0 && trig_frame < 0) {   /* SNES low-RAM address; Genesis keeps it at $FF8000+a */
			int v = is_gen ? sysram[(0x8000 + trig_addr) ^ 1] : sysram[trig_addr];
			if (v == trig_val) {
				if (++trig_k < trig_n) { trig_addr = trig_a[trig_k]; trig_val = trig_v[trig_k]; }
				else { trig_frame = cur_frame; fprintf(stderr, "trigger at frame %d\n", cur_frame); }
			}
		}
		for (int k = 0; k < npokes; k++)
			if (cur_frame >= pokes[k].a && cur_frame <= pokes[k].b && pokes[k].addr < sysram_n)
				sysram[pokes[k].addr] = pokes[k].val;
		retro_run();
		for (int s = 0; s < nshots; s++) if (shot_at[s] == cur_frame) save_png(shot_file[s]);
		if (every_n && cur_frame % every_n == 0) {
			char pth[1024];
			snprintf(pth, sizeof pth, "%s/f%05d.vram", every_dir, cur_frame);
			dump(pth, retro_get_memory_data(RETRO_MEMORY_VIDEO_RAM), retro_get_memory_size(RETRO_MEMORY_VIDEO_RAM));
			snprintf(pth, sizeof pth, "%s/f%05d.ram", every_dir, cur_frame);
			dump(pth, sysram, sysram_n);
		}
		if (ramstat) {
			static uint8_t *st; static size_t stn;
			if (!st) {
				stn = sysram_n; st = calloc(stn, 1);
				FILE *f = fopen(ramstat, "rb"); if (f) { fread(st, 1, stn, f); fclose(f); }
			}
			for (size_t a = 0; a < stn; a++) if (sysram[a] != 0x55) st[a] = 1;
			if (cur_frame == frames - 1) { FILE *f = fopen(ramstat, "wb"); fwrite(st, 1, stn, f); fclose(f); }
		}
		if (fbfull) { static FILE *ff; if (!ff) ff = fopen(fbfull, "wb");
			uint16_t wh[2] = { fb_w, fb_h }; fwrite(wh, 2, 2, ff);   /* per frame: w, h, then rows */
			for (unsigned y = 0; y < fb_h; y++) fwrite((const uint8_t *)fb + y * fb_pitch, 2, fb_w, ff); fflush(ff); }
		if (ramfull) { static FILE *rf; if (!rf) rf = fopen(ramfull, "wb"); fwrite(sysram, 1, sysram_n, rf); fflush(rf); }
		if (ramlog) {   /* SNES low RAM $0000-$1FFF of every frame, in SNES order */
			static FILE *rl; if (!rl) rl = fopen(ramlog, "wb");
			uint8_t lo[0x2000];
			if (strstr(core_base(argv[1]), "genesis")) {      /* Genesis: SNES $xxxx at $FF8000+xxxx, host-endian words */
				for (int a = 0; a < 0x2000; a++) { int g = 0x8000 + a; lo[a] = sysram[g ^ 1]; }
			} else memcpy(lo, sysram, 0x2000);
			fwrite(lo, 1, 0x2000, rl);
		}
	}
	if (png) save_png(png);
	if (ramf) {
		/* GPGX stores work RAM as host-endian words; swap back to 68k byte order */
		size_t rn = retro_get_memory_size(RETRO_MEMORY_SYSTEM_RAM);
		uint8_t *src = retro_get_memory_data(RETRO_MEMORY_SYSTEM_RAM), *cp = malloc(rn);
		int swap = strstr(core_base(argv[1]), "genesis") != NULL;
		for (size_t i = 0; i + 1 < rn; i += 2) { cp[i] = src[i + swap]; cp[i + 1] = src[i + 1 - swap]; }
		dump(ramf, cp, rn); free(cp);
	}
	if (sramf) dump(sramf, retro_get_memory_data(RETRO_MEMORY_SAVE_RAM), retro_get_memory_size(RETRO_MEMORY_SAVE_RAM));
	if (vramf) dump(vramf, retro_get_memory_data(RETRO_MEMORY_VIDEO_RAM), retro_get_memory_size(RETRO_MEMORY_VIDEO_RAM));
	if (savef) {
		size_t sn = retro_serialize_size(); void *sb = malloc(sn);
		if (retro_serialize(sb, sn)) dump(savef, sb, sn); else fprintf(stderr, "state save failed\n");
		free(sb);
	}
	if (wavf) {   /* finish the WAV header (rate from the core's AV info) */
		struct retro_system_av_info av; void (*gav)(struct retro_system_av_info *) = dlsym(h, "retro_get_system_av_info");
		gav(&av); uint32_t rate = (uint32_t)(av.timing.sample_rate + 0.5), bytes = wav_frames * 4;
		uint8_t hd[44]; memcpy(hd, "RIFF", 4); uint32_t v = 36 + bytes; memcpy(hd + 4, &v, 4);
		memcpy(hd + 8, "WAVEfmt ", 8); v = 16; memcpy(hd + 16, &v, 4);
		uint16_t w = 1; memcpy(hd + 20, &w, 2); w = 2; memcpy(hd + 22, &w, 2);
		memcpy(hd + 24, &rate, 4); v = rate * 4; memcpy(hd + 28, &v, 4); w = 4; memcpy(hd + 32, &w, 2);
		w = 16; memcpy(hd + 34, &w, 2); memcpy(hd + 36, "data", 4); memcpy(hd + 40, &bytes, 4);
		fseek(wavf, 0, SEEK_SET); fwrite(hd, 1, 44, wavf); fclose(wavf);
		fprintf(stderr, "wav: %u frames at %u Hz\n", wav_frames, rate);
	}
	printf("ran %d frames, %ux%u\n", frames, fb_w, fb_h);
	void (*unload)(void) = dlsym(h, "retro_unload_game");   /* lets cores flush files (coverage) */
	if (unload) unload();
	return 0;
}
