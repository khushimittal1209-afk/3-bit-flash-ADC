# 3-bit Flash ADC

A mixed-signal implementation of a **3-bit Flash Analog-to-Digital Converter (ADC)** using **LTspice** for analog circuit design and **Verilog** for digital encoding logic.

The project demonstrates the complete signal flow from analog input comparison to digital binary output by combining a resistor ladder, CMOS differential comparators, and a thermometer-to-binary priority encoder.

---

## Features

- 3-bit Flash ADC architecture
- 7-stage resistor ladder generating equally spaced reference voltages
- CMOS differential comparator designed and simulated in LTspice
- Hierarchical 7-comparator array
- Thermometer code generation
- Verilog priority encoder
- Bubble-error correction logic
- Functional verification using Icarus Verilog testbench

---

## Project Architecture

```
                 Analog Section
        +---------------------------+
        |       Analog Input (VIN)  |
        +-------------+-------------+
                      |
                      v
            +------------------+
            |  Resistor Ladder |
            | (7 Reference Voltages)
            +------------------+
                      |
      +---------------+---------------+
      |       |       |       |       |
      v       v       v       v       v
   Comparator Array (7 CMOS Differential Comparators)
                      |
                      v
          7-bit Thermometer Code
                      |
                      v
     Priority Encoder + Bubble Correction
                      |
                      v
             3-bit Binary Output
```

---

## Project Structure

```
3-bit-flash-ADC/
│
├── rtl/
│   └── priority_encoder.v
│
├── tb/
│   └── priority_encoder_tb.v
│
├── ltspice/
│   ├── comparator.asc
│   ├── comparator.asy
│   └── flash_adc.asc
│
├── docs/
│   └── results.md
│
└── README.md
```

---

## Analog Design

The analog front-end consists of:

- 7-stage resistor ladder
- CMOS differential comparator
- Hierarchical comparator symbol
- Seven comparator instances
- Transient simulation in LTspice

The resistor ladder divides the reference voltage into seven equally spaced thresholds.

Each comparator compares:

- VIN
- Corresponding reference voltage

and generates one bit of the thermometer code.

---

## Digital Design

The digital backend converts the thermometer code into binary.

Implemented in Verilog:

- Priority Encoder
- Bubble Error Correction
- Simulation Testbench

Bubble correction improves robustness against comparator glitches before encoding.

---

## Example Output

### Thermometer Code

| VIN Range | Thermometer Code |
|-----------|------------------|
| Lowest | 0000000 |
| | 0000001 |
| | 0000011 |
| | 0000111 |
| | 0001111 |
| | 0011111 |
| | 0111111 |
| Highest | 1111111 |

### Binary Output

| Thermometer | Binary |
|------------|--------|
|0000000|000|
|0000001|001|
|0000011|010|
|0000111|011|
|0001111|100|
|0011111|101|
|0111111|110|
|1111111|111|

Bubble-error test results:

| Thermometer | Binary |
|------------|--------|
|0011011|101|
|0111101|110|
|1110111|111|

---

## Simulation

Compile

```bash
iverilog -o sim/priority_encoder rtl/priority_encoder.v tb/priority_encoder_tb.v
```

Run

```bash
vvp sim/priority_encoder
```

---

## Tools Used

- LTspice
- Verilog HDL
- Icarus Verilog
- Git
- GitHub

---

## Future Improvements

- StrongARM latch comparator
- Comparator offset analysis
- DNL/INL characterization
- Power consumption analysis
- Layout implementation
- FPGA implementation of digital backend

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

- Flash ADC architecture
- CMOS differential comparator design
- Hierarchical analog circuit design
- Thermometer code generation
- Verilog RTL development
- Bubble-error correction
- Mixed-signal system integration
- Functional verification

---

## Author

**Khusi Mittal**

Electrical and Electronics Engineering (EEE)

Interested in Analog IC Design, Mixed-Signal Design, RTL Design, and VLSI.
