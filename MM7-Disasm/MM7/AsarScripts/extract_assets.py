#!/usr/bin/env python3
"""macOS/Linux replacement for ExtractAssets.bat (USA ROM only).

Parses AssetPointersAndFiles.asm and copies each asset's byte range out of
MM7.sfc (headerless HiROM) into the folder the .bat script would use.
Usage: python3 extract_assets.py [path/to/MM7.sfc]
"""
import hashlib, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
USA_MD5 = "301d8c4f1b5de2cd10b68686b17b281a"
DEST = {
    "UncompressedGFX": "../Graphics",
    "CompressedGFX": "../Graphics/Compressed",
    "Map16": "../Tilemaps/Map16",
    "Map32": "../Tilemaps/Map32",
    "TileBehavior": "../Tilemaps/Map16/TileBehaviorData",
    "Tilemap": "../Tilemaps",
    "LevelData": "../LevelData",
    "SPCData": "../SPC700",
}

def hirom_to_pc(addr):
    return addr & 0x3FFFFF

def main():
    rom_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "MM7.sfc")
    rom = open(rom_path, "rb").read()
    if len(rom) % 0x8000 == 0x200:
        rom = rom[0x200:]
    md5 = hashlib.md5(rom).hexdigest()
    if md5 != USA_MD5:
        sys.exit(f"ROM MD5 {md5} is not the USA ROM ({USA_MD5})")

    src = open(os.path.join(HERE, "AssetPointersAndFiles.asm")).read().splitlines()
    names = {}
    for i, line in enumerate(src):
        m = re.match(r"^(\w+):\s*$", line)
        if m and i + 1 < len(src):
            n = re.match(r'^\s*db\s+"([^"]+)"', src[i + 1])
            if n:
                names[m.group(1)] = n.group(1)

    section, count = None, 0
    for line in src:
        m = re.match(r"^(\w+)PointersStart:", line)
        if m and m.group(1) in DEST:
            section = m.group(1)
            continue
        if re.match(r"^\w+PointersEnd:", line):
            section = None
            continue
        m = re.match(r"^\s*dl\s+\$([0-9A-Fa-f]+),\$([0-9A-Fa-f]+),(\w+),\w+", line)
        if section and m:
            start, end = hirom_to_pc(int(m.group(1), 16)), hirom_to_pc(int(m.group(2), 16))
            out_dir = os.path.normpath(os.path.join(HERE, DEST[section]))
            os.makedirs(out_dir, exist_ok=True)
            with open(os.path.join(out_dir, names[m.group(3)]), "wb") as f:
                f.write(rom[start:end])
            count += 1
    print(f"Extracted {count} files")

if __name__ == "__main__":
    main()
