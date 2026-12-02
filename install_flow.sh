#!/bin/bash
#
# Install the BDF-to-VHDL-and-start-Modelsim Flow on Linux
#
# (c)2026 Jesse op den Brouw
#
# Run this command in the same directory as the TMF file
#

TMF_FILE=tmwc_BDF_Compile_And_Simulation.tmf

sed -E "s#H:/QUARTUS/common#$(pwd)#" $TMF_FILE > $HOME/.altera.quartus/$TMF_FILE

if [ $? -eq 0 ]; then
    echo "Successfully installed the script"
else
    echo "Error: installation made an error!"
fi

