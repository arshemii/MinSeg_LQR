# LQR-Based Self-Balancing MinSeg Robot with Simulink and Simscape

This repository contains a student control project on a MinSeg self-balancing robot.

The main idea was to study the robot in two ways:
1. balance the real robot using Simulink-generated code deployed to Arduino hardware
2. build a Simscape model of the robot and test the balancing behavior in simulation

## What is inside

### Real robot part
In the `real_robot` folder, the main work is about:
- reading gyroscope, accelerometer, and encoder signals
- using a complementary filter for angle estimation
- testing the hardware connection
- validating the DC motor behavior
- trying motor angle control with PID
- designing and applying an LQR controller for balancing

Main files:
- `mymodel.slx` -> main balancing model for the real robot
- `data.m` -> robot parameters and LQR design
- `bestQR.m` -> tuning notes for Q and R
- `cnctest.slx` -> connection and measurement test
- `PIDtest.slx` -> motor control test
- `testingdata.m` -> plotting and checking measured data

### Simulation part
In the `simscape` folder, the project includes:
- a Simscape model of the MinSeg robot
- model parameters
- CAD files used for the simulated robot
- extra Simulink files related to the simulation setup

## Software used
- MATLAB
- Simulink
- Simscape / Simscape Multibody
- Arduino support for Simulink code generation

## Notes
This is a student project, so the repository is intentionally simple.  
Only the main source models, scripts, CAD files, and demo assets are included.  
Generated build folders and temporary files were removed to keep the repository cleaner.

## Videos

You can watch two demo files that are stored in the `assets` folder.  
They show the final behavior of the robot in both simulation and real:

- [Real robot balancing demo](assets/real_robot_demo.mp4)
- [Simscape simulation demo](assets/simscape_demo.mp4)
