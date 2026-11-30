#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 1.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 1.1 " + sym.dot.c + " Voltage divider",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Voltage dividers' outputs], "a1", height: 74pt)
#topic([Task A2: Voltage divider, but what about the current?], "a2", height: 74pt)
#topic([Task A3: How to deal with a range of load resistors?], "a3", height: 74pt)
#topic([Task A4: More complex circuits with voltage dividers], "a4", height: 74pt)
#topic([Task A5: Distinguish $U_"pp"$, $U_"p"$, $U_"rms"$], "a5", height: 74pt)
#topic([Task A6: Which DMM range gives the best accuracy?], "a6", height: 74pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Simple voltage divider], "s1", height: 140pt)
#topic([Task S2: Use LTspice to build the simulation of connected voltage dividers], "s2", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Building simple voltage dividers on a breadboard], "i1", height: 86pt)
#topic([Task I2: Currents], "i2", height: 86pt)
#topic([Task I3: Build and measure two simple dividers], "i3", height: 86pt)
#topic([Task I4: Connect divider outputs (parallel dividers)], "i4", height: 86pt)
#topic([Task I5: Stack dividers in series], "i5", height: 86pt)
#topic([Task I6: Measure $U_"rms"$ with a digital multimeter], "i6", height: 86pt)
#topic([Task I7: Load effects and output setup], "i7", height: 86pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Compare predicted, simulated, and measured output voltages], "c1", height: 114pt)
#topic([Task C2: Relate voltage ratios to current levels], "c2", height: 114pt)
#topic([Task C3: Explain loading and combined dividers], "c3", height: 114pt)
#topic([Task C4: Connect function-generator settings to divider behaviour], "c4", height: 114pt)

#closing(
  reflect_height: 150pt,
)
