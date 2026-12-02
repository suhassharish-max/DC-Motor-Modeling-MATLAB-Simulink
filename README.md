# Modeling of DC Motor Using MATLAB and Simulink

**Internship Project – 2**  
**Author:** Suhas S H

This repository contains MATLAB code and a Simulink model-builder script for
the DC motor mathematical model described in the accompanying internship report.
The model takes armature voltage as input and produces angular speed as output.

## Repository structure

```text
dc-motor-modeling-github/
├── README.md
├── .gitignore
├── report/
│   └── project_report.pdf
├── src/
│   └── dc_motor_model.m
├── simulink/
│   └── build_simulink_model.m
├── images/
│   └── dc_motor_speed_response.png
└── results.csv
```

## Requirements

- MATLAB
- Control System Toolbox for `tf`, `step`, and `dcgain`
- Simulink for the optional block-diagram model

## MATLAB: run the speed-response simulation

1. Open MATLAB and set the Current Folder to this repository.
2. Open `src/dc_motor_model.m`.
3. Run the script.
4. The script creates the transfer function, plots the response to a 12 V step,
   prints the steady-state speed, and saves `dc_motor_speed_response.png`.

## Simulink: create the block diagram

1. Open MATLAB with Simulink installed.
2. Set the Current Folder to the repository.
3. Run `simulink/build_simulink_model.m`.
4. The script creates and saves `dc_motor_simulink_model.slx`.
5. Open the generated model and click Run. Open the Scope to view angular speed.

The generated model uses the block sequence:

`Step (12 V) → Transfer Fcn → Scope`

## Motor parameters from the report

| Parameter | Symbol | Value |
|---|---:|---:|
| Armature resistance | R | 1 Ω |
| Armature inductance | L | 0.5 H |
| Torque constant | Kt | 0.01 N·m/A |
| Back-EMF constant | Ke | 0.01 V·s/rad |
| Rotor inertia | J | 0.01 kg·m² |
| Viscous friction coefficient | B | 0.1 N·m·s/rad |

## Mathematical model

Electrical equation:

`Va(t) = L(di/dt) + R i(t) + Ke ω(t)`

Mechanical equation with zero load torque:

`J(dω/dt) + Bω(t) = Kt i(t)`

Transfer function:

`Ω(s)/Va(s) = Kt / [(Ls + R)(Js + B) + KtKe]`

For the report's parameters:

- Numerator: `[0.01]`
- Denominator: `[0.005 0.051 0.1001]`

## Output plot

![DC motor speed response](images/dc_motor_speed_response.png)

This plot is generated from the transfer function and a 12 V step input using a
numerical simulation. It is a generated result, not a screenshot captured from
MATLAB or Simulink. Run the MATLAB script to generate the corresponding figure
inside MATLAB.

## Note about a value in the report

Using the listed transfer function, the DC gain is `0.01 / 0.1001`.
For a 12 V step, the calculated steady-state speed is approximately **1.1988 rad/s**.
The report's Scope interpretation mentions a value near **0.05 rad/s**. These
values do not agree with the stated transfer function and 12 V input. This
repository preserves the report's parameters and transfer function and shows
the value calculated from them; check the original model settings if the
0.05 rad/s value is intended.

## Original report

The original 21-page internship report is included in `report/project_report.pdf`.
