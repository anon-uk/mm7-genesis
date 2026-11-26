# unit402 notes (`CODE_C0159C..CODE_C01ADA`)

- `CODE_C015B9`/`CODE_C015C4`/`CODE_C015CD`: Clears `$7E:E800..$7E:EFFF` (`WRAM7E+$6800`) and queues a `$0500` DMA to VRAM `$0800` or `$0C00`.
- `CODE_C018EC..CODE_C01ADA`: Debug sprite viewer loop and HUD `$0600` hex-display updater; uses `a5 = W+$0C00` direct page.
