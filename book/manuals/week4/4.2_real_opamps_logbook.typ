#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 4.2",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 4.2 " + sym.dot.c + " Real opamps",
  prep_height: 78pt,
)

#section("ANTICIPATE")
#topic([Task A1: Choose $R_a$ to isolate $V_"offset"$], "a1", height: 68pt)
#topic([Task A2: Choose $R_a$ to isolate $I_"bias"$], "a2", height: 68pt)
#topic([Task A3: Design three amplifiers and predict their bandwidth], "a3", height: 68pt)
#topic([Task A4: Predict the slew-limited frequency and the full power bandwidth], "a4", height: 68pt)
#topic([Task A5: Choose the minimum load resistance], "a5", height: 68pt)
#topic([Task A6: Design the integrator], "a6", height: 68pt)

#pagebreak()
#section("SIMULATE")
#topic([Task S1: Simulate the bias / offset test circuit], "s1", height: 132pt)
#topic([Task S2: Open-loop and closed-loop frequency response], "s2", height: 132pt)
#topic([Task S3: The integrator drifts unless you tame it], "s3", height: 132pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 205pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Measure $V_"offset"$ and $I_"bias"$, then pool the class results], "i1", height: 124pt)
#topic([Task I2: GBW and slew rate from one amplifier], "i2", height: 130pt)
#topic([Task I3: Find the output current limit], "i3", height: 104pt)
#topic([Task I4: Build the integrator, watch it drift, scale its slope], "i4", height: 130pt)
#topic([Task I5: Tame the integrator], "i5", height: 118pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Bias and offset, three columns], "c1", height: 130pt)
#topic([Task C2: Gain-bandwidth product as a constant], "c2", height: 130pt)
#topic([Task C3: Re-state the golden rules as inequalities], "c3", height: 145pt)

#closing(
  reflect_height: 180pt,
)
