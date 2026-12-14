# Crash Bandicoot — Original 3DS / 2DS Static Recompilation (`PSX2CTR`)

> **Status: Work in Progress / Pre-Alpha (`O3DS`)** — A standalone **monolithic** static recompilation branch of *Crash Bandicoot* (**USA, `SCUS-94900`**) built on [PSX2CTR](https://github.com/CheeserLPC/PSX2CTR), targeting **Original Nintendo 3DS / 2DS** hardware (268 MHz dual-core ARM11, 128 MB FCRAM). This edition builds a single standalone `crash.3dsx` directly from your disc and **does not include the Universal Runner split or Over-the-Air (OTA) updates**.

**No copyrighted game assets, prebuilt binaries, or lifted game C sources are included** in this repository—you must build from your own *legally obtained* MODE2/2352 `.bin` disc dump of *Crash Bandicoot* (`SCUS-94900`).

> **Have a New Nintendo 3DS / New 2DS XL?** Use **[CheeserLPC/Crash-PSX2CTR-N3DS](https://github.com/CheeserLPC/Crash-PSX2CTR-N3DS)** instead—it is the hardware-verified **60 FPS / Stereo 3D / 800px 2D** split/OTA edition with 178 MB CIA support!

---

## Building (`BUILD_MODE=monolithic`)

### Prerequisites
- [devkitPro](https://devkitpro.org/) with `3ds-dev` (`dkp-pacman -S 3ds-dev`)
- Python 3.10+
- Your legally obtained **MODE2/2352** `.bin` dump of *Crash Bandicoot* (USA, `SCUS-94900`)

1. Clone with submodules:
   ```bash
   git clone --recursive https://github.com/CheeserLPC/Crash-PSX2CTR-O3DS.git
   cd Crash-PSX2CTR-O3DS
   ```
2. Extract `SCUS_949.00` and lift to C (into `../Crash-PSX2CTR-Testing` by default, or pass `TESTING_DIR=.`):
   ```bash
   python3 external/PSX2CTR/tools/extract_ps1_iso.py path/to/crash.bin assets/disc1 --files SCUS_949.00
   python3 external/PSX2CTR/tools/lift_ps1.py assets/disc1/SCUS_949.00 src/recomp --config game_config.json
   ```
3. Build `crash.3dsx`:
   ```bash
   make TESTING_DIR=. DEBUG_LOG=0 -j8
   ```

---

## 3DS SD Card Setup

Copy the built `crash.3dsx` and your disc image to your SD card:

```text
sdmc:/3ds/crash/crash.3dsx
sdmc:/crash/disc1.bin
```

Memory cards will be created automatically at `sdmc:/crash/crash_mc1.mcr` and `sdmc:/crash/crash_mc2.mcr`.
