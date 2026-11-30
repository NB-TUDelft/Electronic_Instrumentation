#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 5.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 5.1 " + sym.dot.c + " Diode circuits",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Predict the shunt clipper], "a1", height: 92pt)
#topic([Task A2: Predict the biased clipper], "a2", height: 92pt)
#topic([Task A3: Trace both bridge current paths], "a3", height: 92pt)
#topic([Task A4: Choose a smoothing capacitor], "a4", height: 92pt)
#topic([Task A5: Include the instrument grounds in your bridge], "a5", height: 92pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Simulate the shunt clipper and the biased clipper], "s1", height: 140pt)
#topic([Task S2: Simulate the silicon bridge and the capacitor design], "s2", height: 140pt)
#topic([Task S3: Simulate the misplaced ground clip], "s3", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Build and reconcile the series clipper], "i1", height: 130pt)
#topic([Task I2: Build and reconcile the shunt clipper], "i2", height: 130pt)
#topic([Task I3: Build and reconcile the biased clipper], "i3", height: 130pt)
#topic([Task I4: Build and measure the ALPACA LED bridge], "i4", height: 130pt)
#topic([Task I5: Check the shared grounds and the bridge measurement], "i5", height: 130pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Prediction, simulation, measurement matrix], "c1", height: 150pt)
#topic([Task C2: TA check-off], "c2", height: 150pt)

#closing(
  reflect_height: 150pt,
)
