# Crash Bandicoot (PS1 -> Original 3DS / 2DS) Monolithic Makefile
# Standalone monolithic build (no dynamic loader or networking/OTA overhead).
# Keeps copyrighted assets, lifted C sources, and build outputs out of git.
TESTING_DIR     ?= ../Crash-PSX2CTR-Testing
SDK_DIR         ?= external/PSX2CTR
BUILD_MODE      := monolithic

TARGET_NAME     := crash
APP_TITLE       := Crash Bandicoot (O3DS)
APP_DESCRIPTION := A PSX2CTR Crash Bandicoot Static Recompilation (Old 3DS Monolithic)
APP_AUTHOR      := CheeserLPC

GAME_HOOKS      := game_hooks.c
BUILD_DIR       ?= $(TESTING_DIR)/build-o3ds
RECOMP_DIR      ?= $(TESTING_DIR)/src/recomp
OVL_DIR         ?= $(TESTING_DIR)/src/recomp/overlays
EXE_SRC         ?= $(TESTING_DIR)/assets/disc1/SCUS_949.00

# O3DS code-size tuning (-Os reduces instruction-cache pressure on 268 MHz ARM11)
GAME_CFLAGS     += -Os

include $(SDK_DIR)/platform/3ds/core.mk
