PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
BUILD  := build
DEPS   := deps/libnspire
LIBDIR := $(BUILD)/lib
INCDIR := $(BUILD)/include

CFLAGS  ?= -O2 -Wall
LDFLAGS ?= -L$(LIBDIR) -Wl,-rpath,$(LIBDIR) -lnspire -lusb-1.0

.PHONY: all clean install deps notes transfer help

all: $(BUILD)/send_tns $(BUILD)/list_nspire notes/MA506_PracticeSet5_Key.tns

help:
	@echo "Targets:"
	@echo "  make deps       - clone & build libnspire locally"
	@echo "  make            - build send_tns + list_nspire + .tns"
	@echo "  make notes      - rebuild .tns from Lua (needs luna)"
	@echo "  make transfer   - send notes to a plugged-in TI-Nspire"
	@echo "  make install    - install helpers to $(BINDIR)"
	@echo "  make clean"

deps: $(LIBDIR)/libnspire.so

$(DEPS):
	mkdir -p deps
	git clone --depth 1 https://github.com/Vogtinator/libnspire.git $(DEPS)

$(LIBDIR)/libnspire.so: $(DEPS)
	cd $(DEPS) && ./configure --prefix="$(CURDIR)/$(BUILD)"
	# Avoid regenerating outdated autoconf bits on modern hosts
	cd $(DEPS) && touch aclocal.m4 configure Makefile.in src/Makefile.in src/api/Makefile.in config.h.in
	$(MAKE) -C $(DEPS) -j$$(nproc)
	$(MAKE) -C $(DEPS) install

$(BUILD)/send_tns: tools/send_tns.c $(LIBDIR)/libnspire.so
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -o $@ $< -I$(INCDIR) $(LDFLAGS)

$(BUILD)/list_nspire: tools/list_nspire.c $(LIBDIR)/libnspire.so
	mkdir -p $(BUILD)
	$(CC) $(CFLAGS) -o $@ $< -I$(INCDIR) $(LDFLAGS)

notes: notes/MA506_PracticeSet5_Key.tns

notes/MA506_PracticeSet5_Key.tns: notes/MA506_PracticeSet5_Key.lua
	@command -v luna >/dev/null || { echo "luna not found; install ndless-luna (AUR: ndless-luna-git)"; exit 1; }
	luna notes/MA506_PracticeSet5_Key.lua notes/MA506_PracticeSet5_Key.tns

transfer: $(BUILD)/send_tns notes/MA506_PracticeSet5_Key.tns
	./tools/send-to-calc.sh

install: $(BUILD)/send_tns $(BUILD)/list_nspire
	install -d $(BINDIR)
	install -m 755 $(BUILD)/send_tns $(BINDIR)/nspire-send-tns
	install -m 755 $(BUILD)/list_nspire $(BINDIR)/nspire-list
	install -m 755 tools/send-to-calc.sh $(BINDIR)/nspire-send-notes

clean:
	rm -rf $(BUILD)
	rm -f send_tns list_nspire
