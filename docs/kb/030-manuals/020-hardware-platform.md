---
summary: >-
  The ALPACA board and bench instruments; ALPACA box 2026 student kit
  components memorandum (box resistors, capacitors, LEDs, diodes/photodiode,
  opamps, jumpers, plus on-board ALPACA switchable and variable resistors,
  with Farnell part numbers and authoring implications); legacy test boards
  are phased out; schematics, not breadboard layouts; MicroPython, Belay, and
  LTspice; extra components go in a plan Bill of Materials. AGENTS.md section
  4 before the split.
---

# Hardware platform

* The teaching hardware is **ALPACA**, a custom RPi Pico based board with an on-board breadboard, decoupling, attenuation front-end, DAC, and ADC. A new revision is currently in development.
* Bench instruments around the ALPACA: dual-rail bench supply ($\pm 12\,\mathrm{V}$ typical), function generator, bench oscilloscope, $5\,\mathrm{1/2}$ digit DMM.
* The legacy **test boards** are being phased out. New manuals build circuits from scratch on the ALPACA breadboard. Reuse of the legacy testboard Fritzing diagrams is therefore not appropriate.
* Provide circuit schematics and conceptual diagrams, not proposed breadboard layouts. Students should translate the schematic to the ALPACA breadboard as part of problem-based e-learning. Only include breadboard photos when they document fixed hardware orientation or safety-critical pin locations, not as step-by-step layouts.
* Software for student-side automation: **MicroPython** on the Pico. Where a manual needs to ship a tight sampling loop or a long automated sweep on the device, the [Belay](https://belay.readthedocs.io/) Python library is the recommended host-to-Pico bridge (see [helpers/belay/voltammetry/](../../../helpers/belay/voltammetry/) for a working example). LTspice is the simulator.
* If a manual needs an extra bulk component (an opamp, a photodiode, a special capacitor), add it to a Bill of Materials section in the manual's plan document; the user will order it.

## Student kit components (memorandum, ALPACA box 2026)

Students have **only** the loose components in the ALPACA box 2026 plus the on-board ALPACA Sandbox resistors listed below. Any component or value outside these lists must be added explicitly to a manual's plan Bill of Materials so it can be ordered first (or noted as a series or parallel combination of stocked parts).

### Loose box inventory (with Farnell part numbers)

* **Resistors** (all $1/4\,\mathrm{W}$, $\pm 5\%$ carbon film axial, from kit `CFR0W4JE006KIL`):
  `15`, `47`, `100`, `150`, `220`, `330`, `470`, `1k`, `3.3k`, `6.8k`, `10k`, `22k`, `47k`, `100k`, `220k` ($\Omega$), plus `(10M)` ($10\,\mathrm{M}\Omega$, listed in parentheses on the kit sheet as a special high-value resistor; confirm availability before relying on it in new manuals).
* **Capacitors**:
  * `220 nF`: `MPMEF250P22J0F200` (Multicomp Pro, metallized PET film, non-polarized, $250\,\mathrm{V}$, $\pm 5\%$).
  * `470 nF`: `MPMEF250P47J0F200` (Multicomp Pro, metallized PET film, non-polarized, $250\,\mathrm{V}$, $\pm 5\%$).
  * `47 uF`: `MCGPR35V476M6.3X11` (Multicomp Pro, aluminum electrolytic, **polarized**, $35\,\mathrm{V}$, $\pm 20\%$).
  * `100 uF`: `ESK107M035AE3AA` (KEMET, aluminum electrolytic, **polarized**, $35\,\mathrm{V}$, $\pm 20\%$).
* **Opamps** (the **only** opamps in the standard kit):
  * **2x `TL072IP`**: dual JFET-input opamp in a DIP-8 package (pin 4 is $V_-$, pin 8 is $V_+$).
  * **`TL074CN`**: quad JFET-input opamp in a DIP-14 package (pin 4 is $V_+$, pin 11 is $V_-$).
* **Diodes and photodiode**:
  * **`1N4148`**: fast silicon small-signal switching diode.
  * **`SFH 203`**: ams OSRAM $5\,\mathrm{mm}$ clear silicon PIN photodiode ($400$ to $1100\,\mathrm{nm}$ spectral range).
* **LEDs**:
  * **Blue**: `C503B-BCS-CV0Z0461` (Cree LED, $5\,\mathrm{mm}$ round through-hole).
  * **Red**: `MP008545` (Multicomp Pro, through-hole).
  * **RGB**: `MP008267` (Multicomp Pro, $5\,\mathrm{mm}$ 4-pin white diffused, common cathode).
* **Jumpers**:
  * **`881545-1`**: TE Connectivity 2-position, $2.54\,\mathrm{mm}$ pitch shunt jumper (jumper busbar).

### On-board ALPACA Sandbox resistors

In addition to the loose resistors in the box, every ALPACA board includes two floating Sandbox resistor blocks that students can wire directly into breadboard circuits:

* **Switchable Resistor** (two floating terminals at `J612`, jumper header `J614`, **one** per board): a tapped series resistor ladder giving `50`, `100`, `250`, `500`, `1k`, `2.5k`, `5k`, `10k`, `25k`, `50k`, `100k`, `500k` ($\Omega$) when a single jumper is placed on the corresponding row, and **`1M`** ($1\,\mathrm{M}\Omega$) with **no jumper** installed.
* **Variable Resistor (`Rvar`)** (header `J607`, **one** per board): a $10\,\mathrm{k}\Omega$ potentiometer (`RV601`) across pins `A` and `C`, with wiper pin `B` wired through a series protection resistor (`R601`, $150\,\Omega$ on ALPACA MkII revA).

**Confirmed hardware value (2026-12-03).** The maintainer confirms that the
populated wiper protection resistor `R601` is $150\,\Omega$. The
Sandbox sheet on PDF page 6 of
[the bundled ALPACA diagrams](../../../book/static/ALPACA_v2_diagrams_A3.pdf)
still labels it as $4.7\,\mathrm{k}\Omega$; that label is outdated for the
student boards. The
[Sandbox guide](../../../book/manuals/intros/alpaca2/sandbox_playground.ipynb)
uses the confirmed $150\,\Omega$ value. With `C` unconnected, the nominal
resistance between `A` and `B` is $150\,\Omega$ to
$10.15\,\mathrm{k}\Omega$. Strapping `B` to an outer terminal changes the
network and requires a separate range calculation.

**Manual 5.2 bench choices (2026-12-03).** Use fixed
$100\,\mathrm{k}\Omega$ feedback resistors in both photodiode converters.
Task I1 focuses on building, measuring light responses, and checking sensor
alignment and electrical contacts. Continue when both channels give stable
responses of comparable size. Precise analogue balancing is not a required
bench task: the maintainer's trial found lighting and connections more
significant for this setup. Keep mismatch calculations and feedback
adjustments in the homework simulation, where causes can be controlled.
Later measurements assess ambient-light drift with one software baseline.
Task I2 states all four $10\,\mathrm{k}\Omega$ subtractor resistor values
locally. Use the stocked $220\,\mathrm{nF}$ film capacitors for supply
decoupling. A $91\,\mathrm{k}\Omega$ resistor and a
$20\,\mathrm{k}\Omega$ trimmer are no longer required.

In Task I2, choose and measure the subtractor reference from `Uvar1` at the
bottom of $R_4$. A reference near $1.5\,\mathrm{V}$ gives margin for the test
signals of $\pm 1\,\mathrm{V}$ around the reference. Set ADC0 `J301` to
`AGND` throughout the practicum. Enter the measured reference in the
test script to predict each DAC test output. For the final detector,
replace the DAC inputs with the sensor channels and keep the same reference.
Verify that the shifted output remains between $0.1$ and
$2.9\,\mathrm{V}$ before connecting ADC0. The final code uses the nominal
$3.0\,\mathrm{V}$ ADC scale and a measured software baseline. The DMM and
ADC0 read the same subtractor output.

### Authoring implications

* **Resistors**: values present on the ALPACA switchable resistor (such as `50`, `250`, `500`, `2.5k`, `5k`, `25k`, `50k`, `500k`, and **`1M`**) are available to students without ordering extra parts, so manuals may use them. Keep in mind that there is only **one** switchable resistor per board (so a circuit cannot use two separate $1\,\mathrm{M}\Omega$ resistors at the same time from the switchable block), and placing multiple jumpers selects only the smallest (topmost) tap rather than paralleling values. Loose box resistors do not give full E12 coverage: values such as `270`, `560`, `2.2k`, `4.7k`, `15k`, `33k`, `68k`, and `470k` are neither in the box nor on the switchable resistor (though resistances up to $10\,\mathrm{k}\Omega$ can be dialed in with `Rvar` if needed). Stay within the $0.25\,\mathrm{W}$ power rating of the box resistors (at $12\,\mathrm{V}$ DC, any resistor below $576\,\Omega$ exceeds $0.25\,\mathrm{W}$), or specify series/parallel combinations explicitly.
* **Capacitors**: there are **no** small-value capacitors (`1 nF`, `10 nF`, `100 nF`, `1 uF`, `10 uF`) in the standard box. Only `220 nF` and `470 nF` are non-polarized film capacitors suitable for bipolar AC circuits (such as filters, integrators, and oscillators). Both `47 uF` and `100 uF` are **polarized** aluminum electrolytics ($35\,\mathrm{V}$ rating); never place them across bipolar AC nodes centered at $0\,\mathrm{V}$, and call out polarity explicitly whenever they are used.
* **Opamps**: do not assume any other opamp model (such as `LM358P` or `LM741`) is in the student kit. Both `TL072IP` and `TL074CN` are JFET-input parts in the classic TL07x family (picoamp-level input bias current, $\sim 3\,\mathrm{MHz}$ GBW, $\sim 13\,\mathrm{V/\mu s}$ slew rate). Measurements that rely on bipolar-input characteristics (e.g., tens-of-nanoamp bias currents or a $0.5\,\mathrm{V/\mu s}$ slew rate) will not work with the default kit opamps. Note the package pinout difference whenever a manual switches between `TL072IP` and `TL074CN`: pin 4 is the negative rail on `TL072IP`, but the positive rail on `TL074CN`.
* **Diodes, photodiode, and LEDs**: the `SFH 203` is a clear-package (non-daylight-filtered) PIN photodiode, so ambient room light produces a noticeable DC offset current alongside an LED source. The `MP008267` RGB LED is common cathode, so drive its red, green, and blue anodes through separate current-limiting resistors.
