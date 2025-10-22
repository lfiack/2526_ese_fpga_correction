quit -sim

vcom alu.vhd
vcom alu_tb.vhd

vsim -c work.alu_tb

# INPUTS
add wave -divider Inputs:
add wave -color cyan -radix hex uut/A
add wave -color cyan -radix hex uut/B
add wave -color magenta uut/sel

# OUTPUTS
add wave -divider Outputs:
add wave -radix hex uut/result

run -all