# SPDX-License-Identifier: MIT

# Compile & Synthesize with Quartus, use like:
#   GENERIC_OP=fconv GENERIC_VARIANT=base quartus_sh -t quartus_synth.tcl

package require ::quartus::project

project_open "float_synth"

# Set toplevel generic from environment variables
set op $::env(GENERIC_OP)
set variant $::env(GENERIC_VARIANT)
set_parameter -name OP $op
set_parameter -name VARIANT $variant

# Run complete design flow
load_package flow
execute_flow -compile

# Display summary of flow
file mkdir $op
set file_flow "$op/${variant}_flowsummary.log"
set file_usage "$op/${variant}_usage.log"
set file_fmax "$op/${variant}_fmax.log"
load_package report
load_report "float_synth"
write_report_panel -file $file_flow "Flow Summary"
set fd [open $file_flow "r"]
puts [read $fd]
close $fd
write_report_panel -file $file_usage "Analysis & Synthesis||Analysis & Synthesis Resource Utilization by Entity"
set fd [open $file_usage "r"]
puts [read $fd]
close $fd
write_report_panel -file $file_fmax "Timing Analyzer||Slow 1200mV 85C Model||Slow 1200mV 85C Model Fmax Summary"
set fd [open $file_fmax "r"]
puts [read $fd]
close $fd

project_close
