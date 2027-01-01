# 1. Main board and sound card

## Parts

| Quantity | Part | Number | Place |
|---|---|---|---|
| 2x | Jack 3.5 mm, SJ1-3525NG | `J-015` | J1, J3 |
| 1x | USB-A socket, Molex 0676433910 | `J-012` | J10 |
| 1x | Screw terminal, 2 pins | `J-018` | J6 |
| 6x | Jack 6.35 mm, Neutrik NMJ6HCD2 | `J-017` | J5, J8, J18, J19, J20, J22 |
| 2x | Encoder with push switch, Bourns PEC11R | `SW-004` | SW1, SW2 |
| 1x | Pin header 2 x 20 | `J-020` | sound card J1 |
| 2x | Pin header 2 x 3 | `J-019` | sound card J2, J3 |

## Check the board

1. Look for solder bridges and missing parts

    These places stay **empty**: J2, J4, J7, J12, J16, J25, J26, R9, R31, R33. On the sound card: J4, J5.

    ![Main board as delivered](img/1-delivered.png)

    *The board as you get it.*

2. Measure between TP2 (ground) and TP1, TP3 and the plus pin of J6

    > **Check:** no short at any of the three.

## Solder the large parts

All parts go on the **front**, the side with the large labels. Solder one pin first, check that the part sits flat and straight, then solder the rest.

1. Solder 2x `J-015` to J1 and J3
2. Solder 1x `J-012` to J10
3. Solder 1x `J-018` to J6, with the openings towards the board edge

    ![J1, J3, J10 and J6 soldered](img/2-small-parts.png)

4. Solder 6x `J-017`

    ![All six jacks soldered](img/3-jacks.png)

    > **Check:** all six sit flat on the board. Otherwise they don't line up with the holes in the case.

5. Solder 2x `SW-004` to SW1 and SW2, including the two metal tabs

    ![Encoders soldered](img/4-encoders.png)

    *The front is complete. The colors of the encoders are different in reality.*

## Solder the sound card

The sound card is soldered directly to the **back** of the main board, without sockets. It can't be unplugged later.

1. Put 1x `J-020` and 2x `J-019` into the sound card, from the side **without** parts **[CHECK: taken from the 3D model]**

    ![Sound card with the pin headers](img/5-pin-headers.png)

2. Put the sound card into the outline on the back of the main board. Its parts face **away** from the main board, and you can still see them

    ![Sound card on the back of the main board](img/6-sound-card.png)

    > **Check:** all three headers are in the right holes, and both boards are parallel.

3. Solder one pin at each end, check again, then solder the rest

    **[PHOTO 1: both boards from the side]**

## Solder jumpers

The defaults are right for the kit. You don't have to change anything.

| Jumper | Default | Function |
|---|---|---|
| JP1, JP2 | closed | Serial line between the MIDI controller and the compute module |
| JP3, JP4 | closed | Lets the compute module see what is plugged into OUT L (JP3) and IN L (JP4) |
| JP5, JP6 | open | Close both for balanced outputs. Only with the Pedalboard sound card: a HiFiBerry has 5 V on these pins |
| JP7, JP8 | 1-2 closed | IN R through the input buffer. For direct connection to the sound card: cut 1-2, then close 2-3, always on both |
| JP9, JP10 | 1-2 closed | The same for IN L |

Next: [Display board](../display-board/index.md)
