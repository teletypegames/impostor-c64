# -----------------------------------------
# Makefile – C64 project builder (ACME + VICE)
# -----------------------------------------

PROJECT = impostor-c64

ASM    = acme
EMU    = x64sc
SRC    = main.asm
SRCS   = $(wildcard *.asm) $(wildcard gfx/*.asm)
TARGET ?= $(PROJECT).prg

METADATA = we.metadata.json

UNAME_S := $(shell uname -s)

# CI/CD variables
VERSION_FILE = .version

all: build

deps:
ifeq ($(UNAME_S),Darwin)
	@command -v brew >/dev/null 2>&1 || { echo "Homebrew kell ehhez. Telepitsd: https://brew.sh"; exit 1; }
	brew install acme vice
else
	@echo "A 'deps' target csak macOS-en (Darwin) automatikus. Detektalt OS: $(UNAME_S)"
	@echo "Telepitsd kezzel: acme assembler + VICE emulator (x64sc)."
	@exit 1
endif

build: $(TARGET)

$(TARGET): $(SRCS)
	$(ASM) -f cbm -o $(TARGET) $(SRC)

# gen_text.asm (texts, block art) and gen_music.asm come from tools/content.py
# and the original's tracks in tools/assets; they are committed, so a build
# needs only ACME - rerun this after changing the tools. The graphics are
# WarpEngine Paint exports (assets_src/*.aseprite -> gfx/*.asm)
data:
	python3 tools/build_data.py

run: build
	$(EMU) $(TARGET)

clear:
	rm -f $(TARGET) $(PROJECT)-*.prg $(PROJECT)-*.metadata.json $(VERSION_FILE)

rebuild: clear build

rebuildrun: clear build run

.PHONY: all deps build data run clear rebuild rebuildrun
