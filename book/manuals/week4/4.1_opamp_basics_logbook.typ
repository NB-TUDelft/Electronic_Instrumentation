#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 4.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 4.1 " + sym.dot.c + " Opamp basics",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Derive non-inverting gain from the virtual short], "a1", height: 84pt)
#topic([Task A2: Identify buffer behavior from the limiting cases], "a2", height: 84pt)
#topic([Task A3: Derive inverting gain with a virtual ground], "a3", height: 84pt)
#topic([Task A4: Compare input impedance across configurations], "a4", height: 84pt)
#topic([Task A5: Predict transimpedance gain and polarity], "a5", height: 84pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Simulate non-inverting gain and clipping], "s1", height: 132pt)
#topic([Task S2: Simulate inverting gain and phase], "s2", height: 132pt)
#topic([Task S3: Simulate transimpedance and saturation], "s3", height: 132pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 205pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Build and measure the non-inverting amplifier], "i1", height: 100pt)
#topic([Task I2: Swap resistors and re-measure gain], "i2", height: 76pt)
#topic([Task I3: Buffer a high-impedance source], "i3", height: 100pt)
#topic([Task I4: Build and measure the inverting amplifier], "i4", height: 100pt)
#topic([Task I5: Prepare and test the transimpedance measurement script], "i5", height: 85pt)
#topic([Task I6: Build the transimpedance amplifier and measure LEDs D4 and D2], "i6", height: 114pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: One table for three configurations], "c1", height: 115pt)
#topic([Task C2: Predicted, simulated, measured gain], "c2", height: 110pt)
#topic([Task C3: When do you reach for a buffer?], "c3", height: 95pt)

#closing(
  reflect_height: 155pt,
)
