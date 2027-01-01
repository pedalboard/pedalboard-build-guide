# 4. Software and test

## Needed

- Finished boards with the compute module, in or outside the case
- Computer in the same network, with [pedalboard-cli](https://github.com/pedalboard/pedalboard-cli)
- For the test: a MIDI device, an expression pedal, a sound source and headphones or an amp

## Install the compute module

1. Write Raspberry Pi OS (Debian Bookworm, 64 bit) to the eMMC memory of the module. Do this before the boards go into the case, because the display board covers the `rpiboot` button

    1. Connect J9 to the computer with a USB cable
    2. Hold the `rpiboot` button (SW11) on the main board while you switch on the power, then release it
    3. Run `rpiboot` on the computer. The module appears as a USB drive
    4. Write the image to this drive with Raspberry Pi Imager
    5. Switch the power off and on again

    **[CHECK: flashing through J9 is not tested yet, see [issue 69](https://github.com/pedalboard/pedalboard-hw/issues/69)]**

2. Add this line to `/boot/firmware/config.txt`:

    ```
    dtoverlay=hifiberry-dacplusadcpro
    ```

3. Install [pedalboard-os](https://github.com/pedalboard/pedalboard-os):

    ```bash
    git clone https://github.com/pedalboard/pedalboard-os.git ~/projects/pedalboard-os
    cd ~/projects/pedalboard-os
    make deps
    make deploy
    make enable
    sudo reboot
    ```

    > **Check:** `make status` shows the services as running.

## Install the MIDI controller

1. Flash the firmware from your computer:

    ```bash
    pedalboard-cli --address ws://<address>:8080 flash pedalboard-midi.uf2
    ```

    **[CHECK: does this work with an empty controller?]**
    **[CHECK: the newest firmware release is from 2023, the kit needs a current one]**

    > **Check:** the displays show "No presets, upload setlist".

2. Upload the example from `pedalboard-cli`:

    ```bash
    pedalboard-cli --address ws://<address>:8080 upload examples/feature-test.yaml
    ```

    **[PHOTO 11: displays and LEDs with the example]**

## Test

- [ ] Both displays show labels, and left and right are not swapped
- [ ] All 8 LED rings and the 2 single LEDs light up
- [ ] All 6 foot switches react
- [ ] Both encoders react, also when you press them
- [ ] MIDI out sends to another device
- [ ] An expression pedal reacts at EXP 1 and EXP 2
- [ ] Sound goes from the input to the output, without loud hum
- [ ] The displays keep running when you gently shake the pedalboard

**Good to know:** only presets 1 to 9 keep their state when you switch off. A larger memory for all 32 presets is planned.

## If something doesn't work

| Problem | Check first |
|---|---|
| Nothing happens | Polarity of the power supply, 5 V between TP3 and TP2 |
| Both displays are dark | One loose or swapped display wire blocks both displays. Then the cable J14 to J3 |
| One display is dark, or both act strangely | [Address of the left display](../display-board/index.md#change-the-address-of-the-left-display) |
| No LEDs at all | Cable J28 to J1 |
| LEDs work up to a certain ring | The LEDs are a chain. Check the last one that works and the next one |
| Controller can't be flashed | Is the compute module running, and the bridge service (`make status`)? |
| No sound | The `dtoverlay` line, then the solder joints of the sound card |
| Hum | The case touches ground in more than one place, for example at a USB socket or a jack |
