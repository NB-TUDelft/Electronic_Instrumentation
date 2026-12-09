#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 5.2",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 5.2 " + sym.dot.c + " Differential measurements",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Find out why you need a difference and common part], "a1", height: 110pt)
#topic([Task A2: Derive the differential amplifier gain], "a2", height: 110pt)
#topic([Task A3: Choosing right experimental settings], "a3", height: 110pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Control the simulated photocurrents with light], "s1", height: 140pt)
#topic([Task S2: Separate mismatch from offset], "s2", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Build and measure the two sensor channels], "i1", height: 140pt)
#topic([Task I2: Test the subtractor before connecting the sensors], "i2", height: 140pt)
#topic([Task I3: Connect the detector and check its range], "i3", height: 140pt)
#topic([Task I4: Calibrate and display five levels], "i4", height: 140pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Compare sensor responses and subtractor rejection], "c1", height: 150pt)
#topic([Task C2: Demonstrate and justify the five-level detector], "c2", height: 150pt)

#closing(
  reflect_height: 150pt,
)
