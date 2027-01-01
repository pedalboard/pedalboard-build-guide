# 2. Display board

## Parts

| Quantity | Part | Number |
|---|---|---|
| 2x | OLED display 1.5 inch, 128 x 128, GME128128-02, **without** pin header | `DS-001` |
| 2x | Display frame, 3D printed: [display-mounting-rack.stl](https://github.com/pedalboard/pedalboard-case/blob/main/generated/display-mounting-rack.stl) | - |
| 16x | Screw M1.6, 8 per display. The 4 outer ones have a **countersunk** head **[CHECK: length]** | - |
| 16x | Nut M1.6 | `M1.6 Nut` |
| 8x | Solid wire, about 0.5 mm. Cut-off resistor legs work well | - |
| 1x | Cable JST PH, 3 pins, plug to plug | `JST-PH-3-100` |
| 1x | Cable JST PH, 4 pins, plug to plug | `JST-PH4-100` |

## Change the address of the left display

Both displays come with the same address. Without this step, they don't work correctly. Left and right are seen from the **front**.

| Display | Printed on the display | Address in the firmware |
|---|---|---|
| Left (U1) | `0x7A` | `0x3D` |
| Right (U2) | `0x78`, as delivered | `0x3C` |

1. On the back of the left display, change the address from `0x78` to `0x7A`: move the small resistor, or open one solder bridge and close the other **[CHECK: resistor or solder bridge, compare with a new display]**

    **[PHOTO 2: the place for the address, before and after]**

    > **Check:** only one of the two positions is connected. Both together short the 3.3 V supply.

## Fix the displays

The frame sits behind the display and holds it on the **back** of the display board. Fix the displays before you solder the wires, so there is no tension in the solder joints.

![Display frame](img/display-frame.png)

*Display frame. The inner four holes are for the display, the outer four for the display board.*

1. Press 8x nut into the pockets of each frame
2. Screw the display to the **inner** four holes of the frame. The labelled pins are at the side with the wide gap **[CHECK: orientation]**
3. Put the display from behind into the opening of the display board. The left one is the one with the changed address
4. Screw the frame to the display board with the **outer** four holes, screw heads on the front. The heads must not stick out, because the board lies flat on the case. If the holes have no chamfer, make one by hand with a countersink bit **[CHECK: order with the case, page 3]**

    > **Check:** the display sits straight in the opening, and the glass is not under pressure. Tighten the screws only lightly, M1.6 threads break easily.

    **[PHOTO 3: display in its frame, on the display board]**

## Connect the displays

1. Compare the labels on the display with the labels at the pads, on the back of the display board. Each pin goes to the pad with the **same name**

    > **Check:** the order is the same on both. Some displays have GND and VCC swapped. Don't connect those straight across, it can destroy the display.

2. Bend 4x solid wire per display into an L shape. Don't use stranded wire, it can break next to the solder joint
3. Put the short end into the hole of the display, and lay the long end flat on the pad on the **back** of the display board. The gap is about 2.3 mm

    ![Pads of the right display, seen from the back](img/display-pads.png)

    *Pads of the right display, seen from the back.*

4. Solder both ends

    **[PHOTO 4: finished connection, back and front]**

    > **Check:** on the front, the wires are flush with the display. Neighbouring wires have no contact.

## Connect the cables

1. Plug the 3-pin cable into LED OUT (J28) on the main board and J1 on the display board
2. Plug the 4-pin cable into OLED OUT (J14) on the main board and J3 on the display board

    > **Only if you use other cables than the ones in the parts list:** first check with the multimeter that pin 1 goes to pin 1. Some ready-made cables are reversed, which swaps plus and minus and can destroy the displays or LEDs.

    ![Connectors on the main board](img/cable-connectors.png)

    ![Display board, back](img/display-board-back.png)

    *Display board, back. J2 stays empty. The left display (U1) is on the right in this view.*

## First power check

Do this **without** the compute module.

1. Connect the power wires to J6 and check the polarity, see [page 3](../case/index.md#connect-the-power)
2. Switch on the power and measure between TP3 and TP2

    > **Check:** 5 V. If something gets hot or smells, switch off immediately.

3. Switch off
4. Put the compute module on the two connectors and press it straight down until both click in **[CHECK: screws and standoffs]**

    ![Compute module on the board](img/compute-module.png)

    *The picture shows a CM4, a CM5 goes in the same place.*

We recommend to do [Software and test](../software/index.md) now, before everything is in the case.

Next: [Case and ground wire](../case/index.md)
