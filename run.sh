#!/bin/bash

echo "======================================"
echo "     MINI-SOC VERILATOR SIMULATION"
echo "======================================"

echo "[1] Checking Verilog files..."

for file in counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v
do
    if [ ! -f "$file" ]; then
        echo "ERROR: $file not found!"
        exit 1
    fi
done

echo "All Verilog files found."

echo "[2] Compiling..."

verilator --binary --timing --trace \
    --top-module mini_soc_tb \
    counter.v alu.v mux2x1.v mini_soc.v mini_soc_tb.v

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "[3] Running simulation..."

./obj_dir/Vmini_soc_tb

if [ $? -ne 0 ]; then
    echo "Simulation failed!"
    exit 1
fi

echo "[4] Simulation completed successfully."

echo "[5] Checking waveform..."

if [ -f dump.vcd ]; then
    echo "dump.vcd created successfully."
else
    echo "ERROR: dump.vcd not found!"
    exit 1
fi

echo "[6] Opening GTKWave..."

gtkwave dump.vcd
