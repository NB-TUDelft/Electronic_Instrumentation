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
SYMATTR Description TL072 JFET-input op amp with datasheet typical non-idealities (25 C): Avol 200k (106 dB), GBW 3 MHz, slew rate 13 V/us, output current limit 40 mA, output swing to 1.5 V from each supply rail, input offset voltage 3 mV, input bias current 65 pA per input. Noise not modelled. Needs TL072.lib next to this symbol (which in turn uses UniversalOpAmp2.lib, shipped with LTspice).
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
