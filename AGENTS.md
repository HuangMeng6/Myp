# Myp

Firmware for the **HC18M584xA** 8-bit microcontroller (PIC mid-range–compatible core).
It drives a multiplexed 7-segment / LED display and reads NTC temperature, VIN voltage,
and bidirectional current via the on-chip ADC + op-amp.

Source files: `main.c` (main loop, Timer1 ISR, ADC sampling), `LED.c` (display multiplexing
and digit-to-segment decoding), `Sys_Int.c` (clock/GPIO/ADC init + ADC offset calibration),
with headers `include.h`, `define.h`, `Sys_Int.h`. The chip SFR header `HC18M584xA.h` is
**not** in the repo — it ships with the vendor IDE.

## Cursor Cloud specific instructions

This is embedded firmware, not a host application. There is **no server, web app, test
suite, or package-manager dependency**, and nothing here can be built or run on a Linux VM.

- **Toolchain (build):** Building requires the proprietary, Windows-only **HC-IDE** and its
  bundled `picc` compiler (installed at `E:\Program Files (x86)\HC-IDE\picc_compiler\`).
  The exact build command is recorded in `log.txt`:
  `picc --chip=18m584xa --asmlist --output=bin --MSGDISABLE=1487:off --RUNTIME=keep --RUNTIME=osccal -M -Ex.err --RUNTIME=init --RUNTIME=clear --CODEOFFSET=4 led.c main.c sys_int.c -Omain.hex`.
  `picc`/the chip device header `HC18M584xA.h` and `18m584xa.cgen.inc` are unavailable on
  Linux and cannot be installed via apt/pip/etc. `sdcc` exists in apt but its PIC14 port is
  disabled in the Debian build, and it cannot target `18m584xa` regardless, so it is not a
  substitute.
- **Running:** The firmware only runs on the physical HC18M584xA chip after flashing
  `main.hex`. There is no Linux-runnable target and no simulator for this device.
- **Prebuilt artifacts are committed:** `main.hex` (final image), plus `main.map`, `main.as`,
  `*.p1`, `*.obj`, `*.rlf`, `x.err` (build/memory report), and `main.hcp` (HC-IDE project).
  The last vendor build succeeded (`log.txt` → `COMPILER SUCCESS`), using ~2442 of 8188
  program words (29.8%).
- **What you CAN verify on Linux:** the integrity of the committed firmware image. `main.hex`
  is standard Intel HEX — parse it and check each record's checksum / EOF record. It contains
  8192 instruction words (full 8K program space, unused locations padded) and validates clean.
- **Lint/test:** none configured; the only compiler diagnostic on record is a benign
  "variable `_temp` is not used" warning (`x.err`).
