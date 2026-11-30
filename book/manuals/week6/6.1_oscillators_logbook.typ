#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 6.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 6.1 " + sym.dot.c + " Relaxation oscillator",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Predict the comparator output], "a1", height: 110pt)
#topic([Task A2: Find the two switching thresholds], "a2", height: 110pt)
#topic([Task A3: Follow one oscillation cycle], "a3", height: 110pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Comparator with and without hysteresis], "s1", height: 140pt)
#topic([Task S2: Connect integrator and comparator to form an oscillator], "s2", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Build and test a simple comparator], "i1", height: 130pt)
#topic([Task I2: Give the comparator two switching thresholds], "i2", height: 130pt)
#topic([Task I3: Build and test the integrator], "i3", height: 130pt)
#topic([Task I4: Connect the integrator to the comparator], "i4", height: 130pt)
#topic([Task I5: Close the loop and test the oscillator], "i5", height: 130pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Compare predictions, simulations, and measurements], "c1", height: 150pt)
#topic([Task C2: Explain the oscillator to a TA], "c2", height: 150pt)

#closing(
  reflect_height: 150pt,
)
