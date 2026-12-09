read_xdc [file join [file dirname [info script]] .. constr timing.xdc]
set_property top $top_module [current_fileset]
update_compile_order -fileset sources_1
synth_design -top $top_module
report_utilization -file [file join $project_dir utilization.rpt]
report_timing_summary -file [file join $project_dir timing.rpt]
write_checkpoint -force [file join $project_dir synthesized.dcp]
