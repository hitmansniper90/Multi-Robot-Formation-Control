# Multi-Robot Formation Control

Nonlinear leader–follower formation control of three nonholonomic mobile robots in MATLAB.

## Demonstration

![Multi-robot formation animation](results/formation_demo.gif)

## Overview

Robot A tracks a figure-eight reference trajectory, while robots B and C follow their respective predecessors at desired distances of 10 and 6 position units. The controller combines feedback linearization, PD feedback, acceleration feedforward, filtered numerical reference derivatives and bounded control inputs.

## Features

- Nonlinear mobile robot dynamics and leader–follower control
- Forward-only motion through linear velocity bounds
- Angular velocity and acceleration saturation
- Low-pass filtering of follower reference derivatives
- Tracking error, formation distance and matrix conditioning diagnostics
- MATLAB animation and GIF export
- MAT and CSV result export

## Results

The nominal simulation runs for 100 seconds with a 0.02-second integration step.

| Metric | Robot A | Robot B | Robot C |
|---|---:|---:|---:|
| Global position RMSE | 0.9781 | 4.8695 | 0.4533 |
| Position RMSE (20–100 s) | 0.0077 | 0.1810 | 0.2190 |
| Maximum linear velocity | 4.4736 | 5.9384 | 7.6517 |
| Maximum absolute angular velocity (rad/s) | 2 | 2 | 2 |
| Maximum absolute acceleration command | 1.5516 | 3 | 3 |
| Reverse motion (%) | 0 | 0 | 0 |

### Trajectory tracking

![Actual and reference trajectories](results/final_trajectories.png)

### Control diagnostics

![Simulation diagnostics](results/final_diagnostics.png)

## Getting started

Requirements: MATLAB with standard plotting and GIF-writing functions. No additional toolbox is explicitly required by the supplied scripts.

Clone or download this repository, open its root directory in MATLAB, then run:

```matlab
addpath('src');
simulation_final;
generate_gif;
```

Outputs are saved in `results/`. Set `animate = false` in `simulation_final.m` to disable live animation.

## Project structure

```text
src/       MATLAB simulation and GIF generation scripts
results/   Simulation data, figures, metrics and animation
```

## Limitations and future work

Results are from a nominal numerical simulation, not physical robot experiments. Robustness to disturbances and parameter uncertainty, collision avoidance and formal stability under saturation have not been validated. Large unsaturated commands can occur during the initial transient. The earlier-version comparison is omitted pending reproducible baseline data and consistent test conditions.

## Authors

- Hail Amine
- Kourta Hamza

## License

MIT License (see LICENSE).
