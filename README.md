🚦 AI-Based Traffic Light Controller (Python + Verilog + ModelSim)

📌 Overview

This project implements an AI-controlled traffic light system using a combination of:

- Python (AI decision model)
- Verilog (hardware FSM design)
- ModelSim (simulation & verification)

The system dynamically adjusts traffic signals based on vehicle density.

---

⚙️ Architecture

Python (AI Model) → ai_decision.txt → Verilog FSM → sim_result.txt → Python

- Python generates traffic decision (00 / 01 / 10 / 11)
- Verilog FSM controls traffic lights
- ModelSim verifies behavior using waveform

---

🧠 AI Decision Logic

Vehicle Count| State| Code
0–24| CLEAR| 00
25–49| LIGHT| 01
50–74| HEAVY| 10
75–100| EMERGENCY| 11

---

🔌 Hardware FSM Behavior

State| Output
CLEAR| All GREEN
LIGHT| N/S Green, E/W Red
HEAVY| N/S Green, E/W Yellow
EMERGENCY| All RED

---

🛠 Tools Used

- Python 3.x
- VS Code
- ModelSim Intel FPGA Starter
- Verilog HDL

---

▶️ How to Run

Step 1: Run Python

python get_decision.py

Step 2: Run ModelSim

vsim work.traffic_light_tb
run -all

---

📊 Results

✔ All 4 traffic states verified
✔ Waveforms captured
✔ Self-check PASS in simulation

---

📸 Waveforms

(Add your screenshots here)

---

💡 Key Learning

- Hardware-software co-design
- FSM design in Verilog
- File-based integration (EDA workflow)
- Simulation & waveform analysis

---

🔗 Author

Thariq
Tagore Engineering College
VLSI Engineering

---

🚀 Future Work

- FPGA implementation
- Real-time camera input
- ML-based vehicle detection

---
