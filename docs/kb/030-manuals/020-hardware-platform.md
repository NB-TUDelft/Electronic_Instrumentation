---
summary: >-
  The ALPACA board and bench instruments; student kit opamps (only 2x TL072IP
  and TL074CN); legacy test boards are phased out; schematics, not breadboard
  layouts; MicroPython, Belay, and LTspice; extra components go in a plan Bill
  of Materials. AGENTS.md section 4 before the split.
---

# Hardware platform

* The teaching hardware is **ALPACA**, a custom RPi Pico based board with an on-board breadboard, decoupling, attenuation front-end, DAC, and ADC. A new revision is currently in development.
* Bench instruments around the ALPACA: dual-rail bench supply ($\pm 12\,\mathrm{V}$ typical), function generator, bench oscilloscope, $5\,\mathrm{1/2}$ digit DMM.
* The legacy **test boards** are being phased out. New manuals build circuits from scratch on the ALPACA breadboard. Reuse of the legacy testboard Fritzing diagrams is therefore not appropriate.
* Provide circuit schematics and conceptual diagrams, not proposed breadboard layouts. Students should translate the schematic to the ALPACA breadboard as part of problem-based e-learning. Only include breadboard photos when they document fixed hardware orientation or safety-critical pin locations, not as step-by-step layouts.
* Software for student-side automation: **MicroPython** on the Pico. Where a manual needs to ship a tight sampling loop or a long automated sweep on the device, the [Belay](https://belay.readthedocs.io/) Python library is the recommended host-to-Pico bridge (see [helpers/belay/voltammetry/](../../../helpers/belay/voltammetry/) for a working example). LTspice is the simulator.
* If a manual needs an extra bulk component (an opamp, a photodiode, a special capacitor), add it to a Bill of Materials section in the manual's plan document; the user will order it.

## Student kit opamps (memorandum)

The **only** opamps available to students in their standard kit are:

* **2x `TL072IP`**: dual JFET-input opamp in a DIP-8 package (pin 4 is $V_-$, pin 8 is $V_+$).
* **`TL074CN`**: quad JFET-input opamp in a DIP-14 package (pin 4 is $V_+$, pin 11 is $V_-$).

Authoring implications:

* Do not assume any other opamp model (such as `LM358P` or `LM741`) is in the student kit. If a manual requires a different opamp, list it explicitly in the manual's plan Bill of Materials so it can be ordered first.
* Both `TL072IP` and `TL074CN` are JFET-input parts in the TL07x family (picoamp-level input bias current, $\sim 3\,\mathrm{MHz}$ GBW, $\sim 13\,\mathrm{V/\mu s}$ slew rate). Measurements that rely on bipolar-input characteristics (e.g., tens-of-nanoamp bias currents or a $0.5\,\mathrm{V/\mu s}$ slew rate) will not work with the default kit opamps.
* Note the package pinout difference whenever a manual switches between `TL072IP` and `TL074CN`: pin 4 is the negative rail on `TL072IP`, but the positive rail on `TL074CN`.
