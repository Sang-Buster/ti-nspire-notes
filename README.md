# ti-nspire-notes

Linux toolkit to build and USB-transfer **TI-Nspire CX** note documents (`.tns`) — no TI desktop software required.

## What this is

| Piece | Role |
|-------|------|
| `tools/send_tns` | Send any `.tns` to a plugged-in calculator |
| `tools/list_nspire` | List files on the calculator |
| `tools/send-to-calc.sh` | One-shot send helper |
| `notes/sample_notes.*` | **Example** paginated Lua notes you can import |
| `udev/` | USB permissions for TiLP / libusb |
| `Makefile` | Build libnspire locally, package Lua → `.tns`, transfer |

Bring your own notes (Lua → Luna → `.tns`), or try the included sample.

## Quick start — import the sample

1. Download `sample_notes.tns` from the [latest release](https://github.com/Sang-Buster/ti-nspire-notes/releases/latest).
2. Power on the TI-Nspire CX and plug in USB.
3. Send it:

```bash
# with this repo
make deps && make && make transfer

# or TiLP
tilp notes/sample_notes.tns
```

4. On the calculator open **My Documents → sample_notes**.
5. Flip pages with **↑ / ↓** or **n / p** (`g` = first, `e` = last).

Working remote path on CX: `/sample_notes.tns`  
(Some units reject `/documents/...`.)

## Ship your own notes

1. Copy `notes/sample_notes.lua` and edit the `pages` tables / `TITLE`.
2. Package with [Luna](https://github.com/ndless-nspire/Luna):

```bash
luna notes/your_notes.lua notes/your_notes.tns
```

3. Send:

```bash
./build/send_tns notes/your_notes.tns /your_notes.tns
# or
REMOTE=/your_notes.tns TNS=notes/your_notes.tns ./tools/send-to-calc.sh
```

## Build

### Dependencies

| Tool | Purpose | Arch example |
|------|---------|--------------|
| `luna` | Lua → `.tns` | `yay -S ndless-luna-git` |
| `libusb` | USB transfer | `pacman -S libusb` |
| `git`, `gcc`, `make` | build | base-devel |
| optional `tilp` | alternate transfer UI | AUR `tilp` |

USB udev (once):

```bash
sudo cp udev/99-tilp.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules && sudo udevadm trigger
```

### Commands

```bash
git clone https://github.com/Sang-Buster/ti-nspire-notes.git
cd ti-nspire-notes
make deps       # clone & build libnspire → ./build
make            # build send helpers + (re)package sample .tns
make transfer   # send sample_notes.tns
make install    # install nspire-send-tns / nspire-list
```

## License

MIT — see [LICENSE](LICENSE).  
[libnspire](https://github.com/Vogtinator/libnspire) is LGPL-3.0 (fetched at build time).
