
# SystemVerilog Digital Design Modules

## Overview
This repository contains a collection of **digital design modules** implemented in **SystemVerilog**.  
It includes fundamental building blocks used in **FPGA and digital logic projects**.

All modules are designed to be **modular, reusable, and synthesizable**, making them suitable for **academic, hobby, and professional projects**.

---

## Modules Included

| Module Name        | Description |
|-------------------|-------------|
| `32_bit`           | Parameterized 32-bit register and arithmetic module |
| `barell_shift`     | Barrel shifter module for combinational/parallel shift operations |
| `encoder`          | Priority and binary encoder modules |
| `mealy_mancestor`  | Mealy finite state machine (FSM) implementations |
| `quartus`          | Project folder for Quartus-specific FPGA implementations |
| `UART Full-Duplex` | UART module supporting simultaneous transmission & reception |

---

## Features
- Full **SystemVerilog HDL** implementation
- Synthesizable and simulation-ready
- Parameterized modules for flexible usage
- Testbenches included for verification
- Modular and reusable design

---

## Directory Structure
```

digital_design_library/
├── 32_bit/
├── barell_shift/
├── encoder/
├── mealy_mancestor/
├── quartus/
├── uart_fullduplex/
├── testbench/
└── README.md

````

---

## How to Use

1. Clone the repository:
```bash
git clone https://github.com/M-shahid-saeed/digital_design_library.git
````

2. Navigate to the desired module folder:

```bash
cd 32_bit   # Example
```

3. Open the HDL files in your preferred simulator:

* **ModelSim**
* **Vivado**
* **Icarus Verilog**

4. Run simulation or synthesis.

---

## Simulation

* Testbenches are provided for each module in the `testbench/` directory.
* Observe waveform outputs to verify module functionality.

---

## Tools & Technologies

* **HDL:** SystemVerilog
* **FPGA Simulation:** ModelSim / Vivado / Icarus Verilog
* **Target Platform:** FPGA / Digital Logic Labs

---

## Applications

* FPGA-based digital systems
* Embedded system designs
* Academic and laboratory projects
* Hardware prototyping and testing

---

## Author

**Muhammad Shahid Saeed**
GitHub: [https://github.com/M-shahid-saeed/digital_design_library)

---

## License

This repository is **open-source** and available for **educational and research purposes**.

```




