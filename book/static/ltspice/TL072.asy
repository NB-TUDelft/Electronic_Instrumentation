Version 4
SymbolType CELL
LINE Normal -32 -32 32 0
LINE Normal -32 32 32 0
LINE Normal -32 -32 -32 32
LINE Normal -28 -16 -20 -16
LINE Normal -28 16 -20 16
LINE Normal -24 20 -24 12
LINE Normal 0 -32 0 -16
LINE Normal 0 32 0 16
LINE Normal 4 -20 12 -20
LINE Normal 8 -24 8 -16
LINE Normal 4 20 12 20
WINDOW 0 16 -32 Left 2
SYMATTR SpiceModel TL072
SYMATTR Prefix X
SYMATTR Description Classic TL072 / TL072I (TI SLOS080, not TL07xH) JFET-input op amp, behavioural model with datasheet typical values at 25 C: Avol 200k (106 dB), GBW 3 MHz, slew rate 13 V/us, output swing to 1.5 V from each supply rail, input offset voltage 3 mV, input bias current 65 pA per input. Ilimit=40m is an approximate short-circuit protection clamp in the model, not a classic TL072I datasheet typical: a real TL072 loses output swing earlier into low-ohm loads because of its internal output resistance. Noise not modelled. Needs TL072.lib next to this symbol (which in turn uses UniversalOpAmp2.lib, shipped with LTspice).
SYMATTR ModelFile TL072.lib
PIN -32 16 NONE 0
PINATTR PinName In+
PINATTR SpiceOrder 1
PIN -32 -16 NONE 0
PINATTR PinName In-
PINATTR SpiceOrder 2
PIN 0 -32 NONE 0
PINATTR PinName V+
PINATTR SpiceOrder 3
PIN 0 32 NONE 0
PINATTR PinName V-
PINATTR SpiceOrder 4
PIN 32 0 NONE 0
PINATTR PinName OUT
PINATTR SpiceOrder 5
