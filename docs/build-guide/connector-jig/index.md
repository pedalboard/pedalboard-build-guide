# Connector jig

Only if CM1 and CM2, the two connectors for the compute module, are **not** on your board yet. With a pitch of 0.4 mm, they are hard to place by hand.

> **The jig is a draft and not tested yet.** Files: [df40c-jig](https://github.com/laenzlinger/df40c-jig)

## Parts

| Quantity | Part | Number |
|---|---|---|
| 2x | Connector Hirose DF40C-100DS-0.4V(58) | `J-010` |
| 1x | Jig | - |
| 2x | Steel pin 1.5 mm, tolerance h6 | - |

## Steps

1. Print the solder paste onto the board
2. Put the jig on the board and push 2x steel pin through the jig and the holes H17 and H18

    ![Place of the connectors](img/connector-place.png)

    *H17 is the small hole at the top right, H18 at the bottom left. The boards have no labels there.*

    **[PHOTO 12: jig on the board]**

3. Put 2x `J-010` into the slots

    > **Check:** with a magnifier, all pins sit on their pads.

4. Place the other parts and solder, with the jig in place
5. Remove the pins and the jig after cooling down

    > **Check:** no solder bridges between the pins.

Next: [Main board and sound card](../main-board/index.md)
