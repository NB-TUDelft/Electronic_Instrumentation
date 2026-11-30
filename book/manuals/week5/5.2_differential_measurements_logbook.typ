#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 5.2",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 5.2 " + sym.dot.c + " Differential measurements",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Two converters by the numbers], "a1", height: 92pt)
#topic([Task A2: Derive the differential amplifier gain], "a2", height: 92pt)
#topic([Task A3: Resistor mismatch sets the CMRR], "a3", height: 92pt)
#topic([Task A4: Fit the difference into the ADC window], "a4", height: 92pt)
#topic([Task A5: Five position levels from one voltage], "a5", height: 92pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Simulate the differential amplifier on its own], "s1", height: 140pt)
#topic([Task S2: Control the simulated photocurrents with light], "s2", height: 140pt)
#topic([Task S3: Separate mismatch from offset, then trim it], "s3", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Build and balance the two sensor channels], "i1", height: 140pt)
#topic([Task I2: Test the subtractor before connecting the sensors], "i2", height: 140pt)
#topic([Task I3: Connect the detector and check its range], "i3", height: 140pt)
#topic([Task I4: Calibrate and display five levels], "i4", height: 140pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Separate sensor balance from subtractor rejection], "c1", height: 150pt)
#topic([Task C2: Demonstrate and justify the five-level detector], "c2", height: 150pt)

#closing(
  reflect_height: 150pt,
)
