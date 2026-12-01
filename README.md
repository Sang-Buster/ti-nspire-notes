# ti-nspire-notes

Transfer study notes to a **TI-Nspire CX** from Linux — without TI’s Windows/macOS software.

This repo ships:

1. **MA506 Practice Set 5 Key** as a paginated Lua notes viewer (`.tns`)
2. A tiny **USB sender** (`send_tns`) built on [libnspire](https://github.com/Vogtinator/libnspire)
3. Optional **udev** rules so TiLP / libusb work without root

## Quick start (calculator already has Luna OS / can open Lua `.tns`)

1. Download `MA506_PracticeSet5_Key.tns` from the [latest release](https://github.com/Sang-Buster/ti-nspire-notes/releases/latest).
2. On Linux, plug in a powered-on TI-Nspire CX.
3. Send the file (pick one):

```bash
# Option A — this repo's helper (after make)
make deps && make && make transfer

# Option B — TiLP GUI/CLI, if installed
tilp notes/MA506_PracticeSet5_Key.tns
```

4. On the calculator: **My Documents → MA506_PracticeSet5_Key**
5. Flip pages with **↑ / ↓**, **n / p**, or Enter. **g** = first page, **e** = last.

> Remote path that works on CX: `/MA506_PracticeSet5_Key.tns`  
> (`/documents/...` is **not** valid on all units.)

## What’s in the notes

Paginated answers for **MA506 Practice Set 5**:

- **Problem 1** — multiclass logistic regression (one-vs-rest, 10 classifiers, probabilities, NaN cost)
- **Problem 2** — MARS rover anomaly classification (linear vs logistic, likelihood, improvements, T/F metrics)

Source: `notes/MA506_PracticeSet5_Key.lua` → packaged with [Luna](https://github.com/ndless-nspire/Luna).

## Build from source

### Dependencies

| Tool | Purpose | Arch example |
|------|---------|--------------|
| `luna` | Lua → `.tns` | `yay -S ndless-luna-git` |
| `libusb` | USB transfer | `pacman -S libusb` |
| `git`, `gcc`, `make`, `autoconf`/`automake` (sometimes) | build libnspire | base-devel |
| optional: `tilp` | alternate transfer UI | AUR `tilp` |

USB permissions (recommended once):

```bash
sudo cp udev/99-tilp.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules && sudo udevadm trigger
```

### Build & send

```bash
git clone https://github.com/Sang-Buster/ti-nspire-notes.git
cd ti-nspire-notes
make deps      # clones & builds libnspire into ./build
make           # builds send_tns, list_nspire; keeps/rebuilds .tns
make transfer  # auto-detect calculator and send
```

Helpers:

```bash
./build/list_nspire          # list files on calculator root
./build/send_tns file.tns /RemoteName.tns
make install                 # installs nspire-send-tns / nspire-list
```

## Layout

```
notes/     Lua source + packaged .tns
tools/     send_tns.c, list_nspire.c, send-to-calc.sh
udev/      99-tilp.rules
Makefile   deps / build / transfer
```

## License

MIT — see [LICENSE](LICENSE).  
libnspire is LGPL-3.0 (fetched at build time, not vendored in releases by default).
