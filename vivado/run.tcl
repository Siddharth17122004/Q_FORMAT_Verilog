# Get module name from Makefile
set top_module [lindex $argv 0]

# Print (for debugging)
puts "Running synthesis for: $top_module"

# Read design file
read_verilog ../src/$top_module.v

# Run synthesis
synth_design -top $top_module

# Generate reports
report_utilization -file ${top_module}_util.rpt
report_timing_summary -file ${top_module}_timing.rpt

# Exit Vivado
exit# Signed multiplier
read_verilog ../src/mul_sign.v
synth_design -top mul_sign
report_utilization -file mul_sign_util.rpt
report_timing_summary -file mul_sign_timing.rpt
reset_project

# Unsigned multiplier
read_verilog ../src/mul_unsign.v
synth_design -top mul_unsign
report_utilization -file mul_unsign_util.rpt
report_timing_summary -file mul_unsign_timing.rpt
