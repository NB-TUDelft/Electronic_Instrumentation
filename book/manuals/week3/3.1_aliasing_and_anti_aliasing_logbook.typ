#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 3.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 3.1 " + sym.dot.c + " Aliasing and anti-aliasing",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Predict aliased frequency and phase sign], "a1", height: 110pt)
#topic([Task A2: Predict square-wave harmonics before sampling], "a2", height: 110pt)
#topic([Task A3: Choose an RC anti-aliasing cutoff], "a3", height: 110pt)

#pagebreak()
#section("SIMULATE")
#topic([Demo 1: Aliasing of a single sine], "s1", height: 140pt)
#topic([Demo 2: Anti-aliasing RC filter], "s2", height: 140pt)
#topic([Demo 3: Deliberate undersampling (equivalent-time sampling)], "s3", height: 140pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Aliasing observed in the time and frequency domains], "i1", height: 140pt)
#topic([Task I2: Aliasing of a square wave], "i2", height: 140pt)
#topic([Task I3: Anti-aliasing RC filter], "i3", height: 140pt)
#topic([Task I4: Reconstruct a periodic signal by equivalent time sampling], "i4", height: 140pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Aliasing observed in the time and frequency domain], "c1", height: 150pt)
#topic([Task C2: Anti-aliasing RC filter], "c2", height: 150pt)
#topic([Task C3: Equivalent time sampling requirements], "c3", height: 150pt)

#closing(
  reflect_height: 150pt,
)
