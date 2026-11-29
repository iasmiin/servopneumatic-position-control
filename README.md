# Position Control and Supervision of a Servopneumatic System

Position control of a pneumatic cylinder driven by a proportional valve, with system identification in MATLAB, controller design (P, PI and PID) and a supervisory system in Elipse E3 connected to LabVIEW.

![Servopneumatic test bench](docs/images/test_bench.png)

*Test bench: pneumatic cylinder, proportional valve, potentiometric position sensor and NI myDAQ.*

## About the project

Team project (4 students) developed in 2022 for the **Integrator Project V** course of the Mechatronics Engineering program at IFSC (Instituto Federal de Santa Catarina), in the institute's pneumatics laboratory.

Pneumatic positioners are light, clean, cheap and easy to maintain, but hard to control because of air compressibility and strong nonlinearities, such as the dead zone of the proportional valve. The goal was to position the piston at a given reference and supervise the process in real time.

### My contributions

I was responsible for the **system identification** and the **controller design**:

- processed the open-loop and closed-loop experiments in MATLAB;
- implemented the integrator and Shamsuzzoha and Skogestad identification methods and selected the best models;
- designed the P, PI and PID controllers by direct synthesis and analytical design (pole placement), and evaluated them in closed-loop tests on the bench.

> **Resumo em português:** projeto em equipe da disciplina de Projeto Integrador V (Engenharia Mecatrônica, IFSC, 2022). Controle de posição de um cilindro pneumático com válvula proporcional: identificação do sistema no MATLAB, projeto de controladores P, PI e PID e sistema supervisório no Elipse E3 conectado ao LabVIEW via Modbus.

## System

| Component | Model / specification |
|---|---|
| Pneumatic cylinder | 200 mm stroke, 8 bar working pressure |
| Proportional valve | Festo MPYE-5-1/8, 0–10 V control signal |
| Position sensor | Potentiometric linear sensor, 0–10 V output |
| Controller / DAQ | NI myDAQ |

- **Manipulated variable:** valve control voltage (0–10 V).
- **Controlled variable:** piston position (0–200 mm).

<p align="center">
  <img src="docs/images/block_diagram.png" width="48%" alt="Closed-loop block diagram">
  <img src="docs/images/wiring_diagram.png" width="48%" alt="Wiring diagram">
</p>

## What was done

### 1. Data acquisition with LabVIEW
LabVIEW was used to scale the inputs and outputs, convert units and record the process variables, with a graphical interface for monitoring.

<p align="center">
  <img src="docs/images/labview_block_diagram.png" width="48%" alt="LabVIEW block diagram">
  <img src="docs/images/labview_interface.png" width="48%" alt="LabVIEW interface">
</p>

### 2. System identification in MATLAB
Open-loop and closed-loop experiments were processed in MATLAB with two identification methods for unstable, fast-response plants:

- **Integrator approximation**, `G(s) = K/s` (best model: K = 436.2).
- **Shamsuzzoha and Skogestad method**, from closed-loop tests, resulting in a first-order plus dead time model.

<p align="center">
  <img src="docs/images/identification_integrator.png" width="48%" alt="Integrator model identification">
  <img src="docs/images/identification_shamsuzzoha_skogestad.png" width="48%" alt="Shamsuzzoha and Skogestad identification">
</p>

*Measured response (solid line) and identified model (dashed line).*

### 3. Controller design
Controllers were designed with two approaches and tested on the bench:

- **Direct synthesis:** P controller for the integrator model, PI for the first-order model and PID for the first-order plus dead time model.
- **Analytical design (pole placement):** P and PI controllers, with the closed-loop pole defined by the settling time measured in open loop.

<p align="center">
  <img src="docs/images/closed_loop_p_analytical_position.png" width="48%" alt="Closed-loop position with analytical P controller">
  <img src="docs/images/closed_loop_p_analytical_error.png" width="48%" alt="Closed-loop error with analytical P controller">
</p>

*Closed-loop staircase test with the analytical P controller: position and error.*

### 4. Supervisory system
A supervisory system was developed in **Elipse E3**, connected to LabVIEW via **Modbus**, with:

- user login with three access levels (administration, operator and engineer);
- real-time charts of position, setpoint, error and control signal;
- setpoint control and controller parameter tuning;
- alarms, alarm history and login/logout history.

<p align="center">
  <img src="docs/images/supervisory_main_screen.png" width="70%" alt="Supervisory system main screen">
</p>

## Results

None of the controllers fully met the specification of zero overshoot, which shows how hard it is to control pneumatic positioners. The **analytical P controller** had the best dynamic behavior, with a maximum error below 10 mm over the 200 mm stroke. The supervisory system worked with the Elipse E3 and LabVIEW connection via Modbus.

Suggested next steps: controllers that account for the process delay and compensation of the proportional valve dead zone.

## Repository structure

```
servopneumatic-position-control/
├── README.md
├── matlab/
│   ├── identification_integrator.m              # Integrator model identification
│   └── identification_shamsuzzoha_skogestad.m   # Shamsuzzoha and Skogestad identification and PI controller
└── docs/
    └── images/                                  # Photos, diagrams and result plots
```

## Tools

MATLAB · LabVIEW · Elipse E3 · Modbus · NI myDAQ

## Author

**Iasmin Bordin**, Mechatronics Engineer (IFSC), responsible for system identification and controller design in a team of four students.
[LinkedIn](https://www.linkedin.com/in/iasmin-bordin-b38487222/)
