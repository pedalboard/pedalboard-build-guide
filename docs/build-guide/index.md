# Open Pedalboard Kit v1: build guide

> **Draft, 1 January 2027.** Written from the board files and issues, not while building.
> **[CHECK]** = to be confirmed on a real build. **[PHOTO 1]** = picture missing, see [open points](open-points.md).

For main board 4.0.1, display board 1.0.1 and the sound card. The small parts are already on the boards. You solder the large parts, connect the boards and put them into the case.

## Steps

1. [Main board and sound card](main-board/index.md)
2. [Display board](display-board/index.md)
3. [Case and ground wire](case/index.md)
4. [Software and test](software/index.md)

Only if you solder the connectors of the compute module yourself: [Connector jig](connector-jig/index.md). Do this first.

## Safety

- **The power input is center negative:** the inner contact of the plug is minus, the outer contact is plus. This is usual for guitar pedals
- **Use an insulated power jack**, with a plastic thread. A metal jack would connect plus to the grounded case and short the power supply, before the fuse
- **9 to 18 V DC only.** Unplug the power before you work on the boards
- **Passive guitars can be connected directly**, the inputs have a buffer for them. Very strong line signals, above about 1.7 V RMS, can distort, see [solder jumpers](main-board/index.md#solder-jumpers) **[CHECK: not tested yet]**
- **The compute module gets hot**, 84 to 86 °C without a heat sink in an open case. Don't use it for long in a closed case without cooling

## Tools

- Soldering iron and solder
- Side cutter
- Small screwdrivers
- Multimeter
- Magnifier

## Main parts

Each page lists its own parts.

- 1x main board, 1x display board, 1x sound card
- 1x Raspberry Pi Compute Module **with eMMC memory**. Tested: CM5. "Lite" modules don't work, there is no SD card slot
- 1x Hammond 1590DD case, with holes
- 1x power supply, 9 to 18 V DC, center negative **[CHECK: minimum current]**

Questions? Ask on [Discord](https://discord.gg/ncyKyryHAc).
