# Traffic Light Controller using Moore FSM (Verilog)

## Overview
This project implements a Moore finite state machine (FSM) to control a traffic light system.

## Features
- 3-state FSM: Green → Yellow → Red
- Moore machine (output depends only on state)
- Fully synchronous design

## Waveform Output

![Waveform](waveform.png)

## Tools Used
- Verilog HDL
- Icarus Verilog (Simulation)
- GTKWave (Waveform analysis)

## How to Run
```bash
iverilog -o traffic traffic_light.v traffic_light_tb.v
vvp traffic
gtkwave traffic.vcd