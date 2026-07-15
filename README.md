# Three-Phase Rectifier with Sine PWM Simulation

## Overview

This project simulates a **three-phase rectifier** system using **Sine PWM (Pulse Width Modulation)** control in MATLAB/Simulink. The simulation covers the design and analysis of power electronic converter stages, including parameter calculation, controller tuning, and hardware-in-the-loop (HIL) verification.

## Project Structure

```
.
├── BTL_GK_rectifier_3_phase_sine_PWM.slx   # Main Simulink model
├── param.m                                 # Parameter calculation script
├── PIL/                                    # Processor-In-Loop simulation results
│   └── PIL_251124/
├── SIL/                                    # Software-In-Loop simulation results
│   └── SIL/
├── .gitignore                              # Git ignore rules for MATLAB/Simulink
└── README.md                               # This file
```

## Key Parameters

The following table summarizes the main design parameters computed in `param.m`:

| Parameter | Symbol | Value / Range | Description |
|-----------|--------|---------------|-------------|
| DC Link Voltage | `vdc` | 650 V | Target DC output voltage |
| Switching Frequency | `Gtriangle` | 500 Hz | Carrier (triangle) wave frequency |
| DC Voltage Ripple | `delta_v_dc` | 13 V (2%) | Allowable ripple on DC link |
| Load Resistance | `RL` | 6.5 Ω | Equivalent DC load |
| Minimum Inductance | `Lmin` | — | Calculated from ripple constraints |
| Maximum Inductance | `Lmax` | — | Calculated from ripple constraints |
| Minimum Capacitance | `Cmin` | — | Calculated from voltage ripple |
| Maximum Capacitance | `Cmax` | — | Calculated from voltage ripple |
| Grid Voltage (RMS) | `vs` | 220 V | Three-phase AC input |
| Grid Frequency | `w` | 50 Hz | Power line frequency |
| Switching Period | `Ts` | 100 µs | Inverse of switching frequency |
| Filter Inductance | `L` | 2 mH | AC-side filter inductor |
| Filter Resistance | `rL` | 0.2 Ω | Inductor parasitic resistance |
| DC Link Capacitance | `C` | 6 mF | DC link filter capacitor |
| Rated Power | `P` | 65 kW | System rated power |

## Controller Design

The system employs a **dual-loop PI controller** structure in the synchronous (d-q) reference frame:

### Current Loop (Inner Loop)

- **Proportional Gain (Kp):** Tuned based on desired current dynamics
- **Integral Gain (Ki):** Set to achieve critical damping
- **Time Constant (`Toc`):** 10 × Ts (fast response)
- **Damping Coefficient (`C_si_c`):** 0.7

### Voltage Loop (Outer Loop)

- **Proportional Gain (Kp):** Derived from bandwidth specification
- **Integral Gain (Ki):** Set to match voltage dynamics
- **Time Constant (`Tov`):** 10 × Toc (slower than current loop)
- **Damping Coefficient (`C_si_v`):** 0.7
- **Cutoff Frequency (`wn`):** ~50 rad/s

## Simulation Modes

| Mode | Directory | Description |
|------|-----------|-------------|
| Model | `./` | Main Simulink model for simulation and design |
| SIL | `./SIL/` | Software-In-Loop — compiled C code simulation |
| PIL | `./PIL/` | Processor-In-Loop — target processor verification |

## Prerequisites

- **MATLAB** R2020a or later
- **Simulink**
- **Simulink 3D Animation** (optional)
- **Real-Time Workshop / Embedded Coder** (for SIL/PIL code generation)

## How to Run

1. Open MATLAB and navigate to this project folder.
2. Run `param.m` to compute and display the design parameters:
   ```matlab
   param
   ```
3. Open the main Simulink model:
   ```matlab
   open_system('BTL_GK_rectifier_3_phase_sine_PWM.slx')
   ```
4. Click **Run** in Simulink to execute the simulation.
5. View results in the scope blocks or export data to the MATLAB workspace for post-processing.

## Design Methodology

### Inductance Calculation

The AC-side filter inductance is determined by:

$$L_{min} = \frac{15 \cdot v_s}{P} \left( \frac{\sqrt{2} \cdot v_s \cdot \omega \cdot T_s^2}{4} + \frac{V_{dc} \cdot T_s}{3} \right)$$

$$L_{max} = \frac{0.9 \cdot v_s^2}{P \cdot \omega}$$

### Capacitance Calculation

The DC link capacitance range is derived from voltage ripple constraints:

$$C_{min} = \frac{1}{2 \cdot \Delta V_{dc} \cdot R_L}$$

$$C_{max} = \frac{T_r}{0.74 \cdot R_L}$$

### PI Controller Tuning

- **Current Loop:**
  $$K_{pc} = \frac{2 \cdot C_{si\_c} \cdot L}{T_{oc}}, \quad T_{ic} = 2 \cdot C_{si\_c} \cdot T_{oc}, \quad K_{ic} = \frac{K_{pc}}{T_{ic}}$$

- **Voltage Loop:**
  $$K_{pv} = \frac{2 \cdot C_{si\_v} \cdot C \cdot V_c \cdot \omega_n}{1.5 \cdot V_d}, \quad K_{iv} = \frac{\omega_n^2 \cdot V_c \cdot C}{1.5 \cdot V_d}$$
