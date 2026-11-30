#import "../tpl/logbook_open.typ": *

#show: logbook.with(
  title: "Log Book Entry 2.1",
  subtitle: "NB2420 Electronic Instrumentation " + sym.dot.c + " Manual 2.1 " + sym.dot.c + " Whack-a-mole",
  prep_height: 85pt,
)

#section("ANTICIPATE")
#topic([Task A1: Connecting an LED to a button in pull-up vs pull-down configuration], "a1", height: 110pt)
#topic([Task A2: Using digital input/output pins to implement more advanced behaviour], "a2", height: 110pt)

#section("FIGURES AND SKETCHES")
#figure_pair([Figure 1], "figure_1", [Figure 2], "figure_2", height: 170pt)

#pagebreak()
#section("IMPLEMENT AND INVESTIGATE")
#topic([Task I1: Seeing the button in action], "i1", height: 130pt)
#topic([Task I2: Connecting the digital input and output pins], "i2", height: 130pt)
#topic([Task I3: Implementing logic for one button and one LED], "i3", height: 130pt)
#topic([Task I4: Scaling up (random LED, 10 times)], "i4", height: 130pt)
#topic([Task I5: Extra functionalities], "i5", height: 130pt)

#pagebreak()
#section("COMPARE AND CONCLUDE")
#topic([Task C1: Pull-up/pull-down configuration and LEDs], "c1", height: 150pt)
#topic([Task C2: Reflect on troubleshooting steps and skills you developed], "c2", height: 150pt)

#closing(
  reflect_height: 150pt,
)
