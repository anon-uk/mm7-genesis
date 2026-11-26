#!/usr/bin/env python3
"""Build MM7 Genesis audio data (music + SFX + Z80 FM/PSG/DAC driver).

Wrapper called by build.sh (`python3 tools/sfxbuild.py ref/sfx build/sfx`):
invokes tools/musicconv.py to convert all 37 SNES songs, 121 SNES SFX,
64 FM/PSG patches, and 6 BRR-decoded 8-bit PCM drum samples from MM7.sfc,
writing out/z80drv.bin, out/sfx.bin (audio.bin), and out/sfx.asm (audio.asm).
"""
import os, shutil, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import musicconv


def main(src_unused, out_dir):
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    rom_candidates = [
        os.path.join(root, "..", "MM7-Disasm", "MM7", "AsarScripts", "MM7.sfc"),
        os.path.join(root, "build", "mm7_patched.sfc"),
    ]
    rom_path = next((p for p in rom_candidates if os.path.exists(p)), None)
    if rom_path is None:
        sys.exit("sfxbuild.py: cannot find MM7.sfc in ../MM7-Disasm/MM7/AsarScripts/ or build/")
    musicconv.main(rom_path, out_dir)
    # Mirror audio.bin/audio.asm to sfx.bin/sfx.asm so main.asm, build.sh, and check_unit.sh work unchanged
    shutil.copyfile(os.path.join(out_dir, "audio.bin"), os.path.join(out_dir, "sfx.bin"))
    shutil.copyfile(os.path.join(out_dir, "audio.asm"), os.path.join(out_dir, "sfx.asm"))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "ref/sfx",
         sys.argv[2] if len(sys.argv) > 2 else "build/sfx")
