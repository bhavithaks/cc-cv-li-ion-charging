# li-ion cc-cv charging simulation

simple matlab simulation of a 1s lithium-ion battery charging controller using a cc-cv (constant current - constant voltage) state machine.

instead of switching modes at a fixed time, it tracks cell voltage, current, and temperature at each step so it behaves like a basic bms loop:

- **cc mode:** charges at a steady `1.0 a` while voltage climbs from `3.0 v`.
- **cv mode:** once voltage reaches `4.19 v`, it clamps at `4.2 v` and lets the current taper down.
- **done:** stops charging (`0 a`) when current drops below `0.05 a`.
- **fault:** cuts current to `0 a` if voltage hits `4.25 v` (ovp) or temp hits `45 c` (otp).

## repo layout

```text
├── src/
│   └── cc_cv_charging.m
├── docs/
│   └── cc_cv_profile.png
└── README.md
```

## how to run

open matlab, go to the repo folder, and run:

```matlab
run('src/cc_cv_charging.m')
```

## output plot

![cc-cv charging profile](src/docs/cc_cv_profile.png)
