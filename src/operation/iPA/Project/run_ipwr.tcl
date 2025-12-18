set work_dir "/home/user/iEDA/src/operation/iPA/Project"
set_design_workspace $work_dir/rpt

read_liberty $work_dir/NangateOpenCellLibrary_slow_ccs.lib
read_netlist $work_dir/netlist.v
link_design aes
read_sdc $work_dir/netlist.sdc
read_vcd $work_dir/sample_100_trace.vcd

report_timing
report_power
exit