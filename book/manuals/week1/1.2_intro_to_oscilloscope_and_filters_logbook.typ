#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 1.2",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 1.2 " + sym.dot.c + " Oscilloscope and filters",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Predict the effect of AC/DC coupling and signal frequency on the measured signal], "a1", height: 110pt)
#topic([Task A2: Triggering], "a2", height: 110pt)
#topic([Task A3: Predict the behaviour of an RC circuit], "a3", height: 110pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Build an RC circuit], "s1", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: AC vs DC coupling mode on the oscilloscope], "i1", height: 140pt)
#topic([Task I2: Triggering on the oscilloscope], "i2", height: 140pt)
#topic([Task I3: Filters], "i3", height: 140pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Explain the effects of AC and DC coupling on the oscilloscope], "c1", height: 150pt)
#topic([Task C2: Understand how to adjust trigger settings], "c2", height: 150pt)
#topic([Task C3: Compare predicted, simulated and measured behaviour of an RC circuit], "c3", height: 150pt)

#closing(
  reflect_height: 150pt,
)
