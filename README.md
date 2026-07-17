#  Parameterized Synchronous FIFO in Verilog HDL

A **parameterized synchronous FIFO (First-In First-Out)** designed using **Verilog HDL**. The project includes RTL implementation, comprehensive functional verification using a custom testbench, and waveform analysis using **GTKWave**.

This project was developed to strengthen RTL design, digital design fundamentals, and verification skills for VLSI/ASIC design roles.

---

## 📌 Features

- Parameterized Data Width
- Parameterized FIFO Depth
- Synchronous Read and Write Operations
- Circular Buffer Implementation
- Full Flag Generation
- Empty Flag Generation
- Overflow Protection
- Underflow Protection
- Simultaneous Read and Write Support
- Functional Verification using Testbench
- Waveform Analysis using GTKWave

---

## 📂 Project Structure

```
FIFO_PROJECT/
│
├── images/
│   └── fifo_waveform.png
│
├── rtl/
│   └── fifo.v
│
├── tb/
│   └── fifo_tb.v
│
├── waveforms/
│
├── .gitignore
├── LICENSE
└── README.md
```

---

## ⚙️ FIFO Specifications

| Parameter | Value |
|-----------|-------|
| Data Width | 8-bit (Configurable) |
| FIFO Depth | 8 Entries (Configurable) |
| Design Type | Synchronous FIFO |
| Language | Verilog HDL |

---

## 🧠 Design Overview

The FIFO is implemented using a memory array and two circular pointers:

- **Write Pointer (`wr_ptr`)**
- **Read Pointer (`rd_ptr`)**

A **count register** is used to keep track of the number of valid data entries inside the FIFO.

Status flags are generated as:

- **Full** → `count == DEPTH`
- **Empty** → `count == 0`

The design supports simultaneous read and write operations while maintaining the correct FIFO count.

---

## 🧪 Test Cases Performed

The following test cases were verified successfully:

- ✅ Reset Verification
- ✅ Single Write
- ✅ Multiple Write
- ✅ Single Read
- ✅ Multiple Read
- ✅ Simultaneous Read & Write
- ✅ Overflow Test
- ✅ Underflow Test

---

## 📊 Simulation Waveform

The waveform generated using **GTKWave** verifies correct FIFO operation.

<p align="center">
  <img src="images/fifo_waveform.png" width="900">
</p>

The waveform demonstrates:

- Correct reset operation
- Sequential write operations
- FIFO read sequence
- Pointer increment and wrap-around
- Count updates
- Full and Empty flag generation
- Overflow handling
- Underflow handling

---

## 🛠️ Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

## ▶️ Compilation

```bash
iverilog -o fifo_sim rtl/fifo.v tb/fifo_tb.v
```

---

## ▶️ Simulation

```bash
vvp fifo_sim
```

---

## ▶️ View Waveform

```bash
gtkwave fifo.vcd
```

---

## 📚 Key Learning Outcomes

During this project, I learned:

- RTL Design using Verilog HDL
- Parameterized Hardware Design
- FIFO Architecture
- Circular Pointer Logic
- Memory Array Implementation
- Full and Empty Flag Generation
- Functional Verification
- Testbench Development
- GTKWave Waveform Analysis
- Debugging RTL Designs

---

## 🚀 Future Improvements

- Asynchronous FIFO
- Almost Full / Almost Empty Flags
- Error Flags
- SystemVerilog Testbench
- Functional Coverage
- Assertion-Based Verification
- UVM Verification Environment

---

## 👨‍💻 Author

**Yash Khodre**

B.Tech Electrical Engineering  
Indian Institute of Technology Tirupati

Interested in:
- RTL Design
- Digital Design
- ASIC Design
- FPGA Design
- VLSI

---

## ⭐ If you found this project useful, consider giving it a star!