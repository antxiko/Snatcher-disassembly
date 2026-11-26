# Snatcher - disassembly

*(También [en castellano](README.es.md).)*

The disassembly of **Snatcher** (スナッチャー; Konami, 1988) for the MSX2: a detective adventure on three 720 KB
disks, with an SCC+ sound cartridge of 64 KB of RAM and no ROM.

- **The 4,320 sectors of the three disks all have an owner**: 71 files, from the loader's own table.
- The **17 code modules** reassemble byte for byte and with them come **the three whole disks** (`make verify`,
  sha1). 35,104 bytes of code; 42.1% of the listing commented and no weak routine.
- The whole script, read from the disks: **251 scenes** on a map (with spoilers), with the menu option that leads
  from one to the next; and all the text, in `textos/`.
- **154 pictures** painted by the engine itself, run from the disks (`tools/dibujos.py`); one, checked against
  openMSX: 0 bytes different.

## The pages

- [The game](docs/THE-GAME.md) (no spoilers) · [The map](docs/THE-MAP.md) (spoilers) ·
  [The texts](docs/THE-TEXTS.md)
- [Curiosities](docs/CURIOSITIES.md)
- [Under the hood](docs/UNDER-THE-HOOD.md)

## Reproducing it

The disk images are not distributed. Put yours in the root as `snatcher1.dsk`, `snatcher2.dsk` and `snatcher3.dsk`
(sha1 in `tools/discos.sha1`) and run `make`. The details are in [Under the hood](docs/UNDER-THE-HOOD.md).

## Thanks

To **FX** (Félix Espina), who used this disassembly to translate the game into Spanish and turn it into a
ROM, and sent what he found along the way: `make` did not work from a clean clone, the script reader was
missing orders (0x23, 0x33, 0x3D, 0x7F), some text pages were cut in the wrong place and there were leftovers
that are not text. It is fixed and checked, and his checked notes are in [Curiosities](docs/CURIOSITIES.md).

## Legal

The game belongs to Konami and its rights holders. The licence in `LICENSE` covers only the tools, the comments,
the analysis and the documentation here.
