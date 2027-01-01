# 3. Case and ground wire

## Parts

| Quantity | Part |
|---|---|
| 1x | Case Hammond 1590DD, with holes |
| 6x | Foot switch actuator Cliff FC7125, with nut |
| 1x | Insulating film between display board and case **[CHECK: to be designed]** |
| 8x | LED ring, acrylic glass |
| 2x | Display window, acrylic glass |
| 2x | Light pipe, acrylic glass |
| 2x | Knob **[CHECK: type]** |
| 1x | Insulated power jack with plastic thread **[CHECK: type]** |
| 2x | Wire for the power jack, red and black |
| 1x | Short wire for the case ground |
| 2x | Ring terminal, the one for H3 small, for M2.5 |
| 1x | Toothed washer |
| 1x | Screw M2.5 with nut, for H3 |
| 6x | Standoff M2.5 with outer thread on one end, for under the foot switches **[CHECK: length, about 10 mm]** |

The rings, windows and light pipes are cut on a CNC machine from one sheet of **smoked** acrylic glass, 2 mm thick, see [Plexiglass parts](https://github.com/pedalboard/pedalboard-case#plexiglass-parts).

## Drill the case

Skip this if your case already has holes.

1. Print the templates at 100 % on A4: [front](https://github.com/pedalboard/pedalboard-case/blob/main/generated/display-cutout-template.pdf) and [sides](https://github.com/pedalboard/pedalboard-case/blob/main/generated/side-panel-template.pdf)

    > **Check:** measure the side strips with a ruler. They must be 120 mm and 188 mm long.

2. Drill and cut the holes. The jack holes are 11.4 mm. **Leave out** the 8 small green holes next to the displays, they are only for the version with a bezel
3. Remove all metal chips and sharp edges

    **[PHOTO 5: finished case, empty]**

### Without a CNC machine: bezel instead of window

The display window needs a clean, stepped cutout. If you cut the case by hand, you can cover the edges with a 3D printed bezel instead: [display-bezel.stl](https://github.com/pedalboard/pedalboard-case/blob/main/generated/display-bezel.stl). Then also drill the 8 small green holes (4 mm), and leave out the 2x display window.

**[CHECK: which screws hold the bezel]**

## Mount the display board

1. Put the insulating film into the case. All holes must be free **[CHECK: to be designed]**
2. Put the display board on the film, with the LEDs towards the front

    > **Check:** no wire and no solder joint touches the case.

3. Push 6x actuator through from the inside
4. From the outside, put on 6x LED ring and then the nuts. The nuts hold the display board

    ![Display board, front, with LED rings and nuts](img/display-board-front.png)

    *Shown without the case. In reality, the lid of the case is between the board and the rings.*

5. Put in the other 2x LED ring around the encoders, 2x display window (or bezel) and 2x light pipe

    **[PHOTO 6: display board in the case, inside and outside]**

## Mount the main board

1. Plug in the two cables between the boards
2. Put the main board in, with the front towards the display board. Guide the encoders, the MIDI jacks and the USB socket into their holes

    **[PHOTO 7: main board in the case]**

3. Fix the six jacks from the outside. The stepped plastic washer sits in the hole, so the metal screw does not touch the case

    **[PHOTO 8: screw and washer of a jack]**

    > **Check:** the metal shells of the USB sockets don't touch the case.

## Support the foot switches

The jacks hold the main board in the case. The standoffs take the force when you step on a foot switch, so that it doesn't bend the board or pull on the jacks.

1. Screw 6x standoff into the round spacers H8 to H13 on the back of the main board, one under each foot switch. Tighten them by hand only, the spacers are just soldered

    > **Check:** the thread of the standoff is not longer than 4 mm. A longer one can push against the foot switch from below.

2. Put the lid on without screws

    > **Check:** the lid lies flat on the case. The standoffs just touch it, or leave a very small gap. If they are too long, they bend the board.

## Connect the power

| Wire | Contact of the plug | Terminal of J6 |
|---|---|---|
| Red, plus | outer | close to the board edge |
| Black, minus | **inner** | further inside, marked with the small triangle |

![J6 and H3](img/power-and-h3.png)

1. Fix the insulated power jack in the back wall, and connect both wires to it
2. Before you connect the other ends to J6, plug in the power supply and measure the polarity at the free ends. They must not touch each other

    > **Check:** the red wire is plus.

3. Unplug the power supply, and screw both wires into J6

## Connect the case to ground

This protects against static discharge. The case gets **one** connection to ground, not more.

1. Put a ring terminal on the mounting hole **H3**, next to J6, and fix it with the M2.5 screw and nut

    > **Check:** it lies on the copper ring only. There is a track about 1.5 mm away.

2. Scratch the paint off around one screw on the case. Fix the other ring terminal there, with the toothed washer

    **[PHOTO 9: the whole ground wire]**

3. With the power supply unplugged, measure. For the last line, close the case first:

    | Between | Result |
    |---|---|
    | Case and **minus** of J6 | contact |
    | Case and **plus** of J6 | **no** contact |
    | Case and lid | contact |

    > **Don't connect the power if the case has contact with plus.**

4. Put on 2x knob

    **[PHOTO 10: finished pedalboard]**

Next: [Software and test](../software/index.md)
