#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 2.2",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 2.2 " + sym.dot.c + " Timed acquisitions",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Timing precision], "a1", height: 110pt)
#topic([Task A2: Sampling rate and signal representation], "a2", height: 110pt)
#topic([Task A3: Data storage and measurement strategy], "a3", height: 110pt)
#topic([Task A4: Frequency sweep planning], "a4", height: 110pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Prepare and check your code], "s1", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Setting up a simple timed measurement], "i1", height: 140pt)
#topic([Task I2: Measuring a slowly changing signal], "i2", height: 140pt)
#topic([Task I3: Generate and inspect a sine wave], "i3", height: 140pt)
#topic([Task I4: Acquire a frequency sweep], "i4", height: 140pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Timing accuracy analysis], "c1", height: 150pt)
#topic([Task C2: Sampling rate limitations], "c2", height: 150pt)
#topic([Task C3: Frequency sweep and signal consistency], "c3", height: 150pt)

#closing(
  reflect_height: 150pt,
)
