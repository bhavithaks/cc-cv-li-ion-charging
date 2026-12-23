# Li-Ion CC-CV Battery Charging Simulation

MATLAB simulation of a 1S Lithium-Ion battery charging controller using a Constant Current–Constant Voltage (CC-CV) state machine. I built this to model how a real BMS transitions between charging modes, cuts off at low taper current, and shuts down on overvoltage or over-temperature faults.

## How It Works

Instead of switching modes at a fixed timestamp, the script steps through `dt = 1 s` and tracks the cell voltage, charging current, and temperature using a simple state machine:

* **CC (Constant Current):** Charges at a steady `1.0 A` while the cell voltage ramps up from `3.0 V`.
* **CV (Constant Voltage):** Once the cell reaches `4.19 V`, it clamps the voltage at `4.20 V` and lets the current taper off exponentially.
* **DONE:** Stops charging (`0 A`) when the taper current drops below `0.05 A`.
* **FAULT:** Cuts current to `0 A` if voltage hits `4.25 V` (OVP) or temperature reaches `45 °C` (OTP).

## Parameters

* **Cell:** 1S Li-Ion (starting at `3.0 V`)
* **CC Current:** `1.0 A`
* **CV Voltage:** `4.20 V`
* **Cutoff Current:** `0.05 A`
* **OVP Limit:** `4.25 V`
* **OTP Limit:** `45.0 °C` (simulated linear rise from `25 °C`)
* **Simulation Time:** `0 – 300 s` (`dt = 1 s`)

## Repo Layout

```
├── src/
│   └── cc_cv_charging.m
├── docs/
│   └── cc_cv_profile.png
└── README.md
```

## How to Run

Open MATLAB, navigate to the repo folder, and run:

```matlab
run('src/cc_cv_charging.m')
```

It generates a dual-axis plot showing the voltage curve on the left axis and the current taper on the right.

## Output Plot

![CC-CV Charging Profile](docs/cc_cv_profile.png)

*(Tip: The default temperature slope finishes charging normally before hitting `45 °C`. If you want to test the OTP fault shutdown, bump the temperature slope in `src/cc_cv_charging.m` from `0.06` to `0.1`.)*
