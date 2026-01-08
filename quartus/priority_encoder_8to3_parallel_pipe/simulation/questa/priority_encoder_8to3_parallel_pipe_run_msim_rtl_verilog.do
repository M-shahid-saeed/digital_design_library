transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+E:/tasks/quartus/priority_encoder_8to3_parallel_pipe {E:/tasks/quartus/priority_encoder_8to3_parallel_pipe/priority_encoder_8to3_parallel_pipe.sv}

vlog -sv -work work +incdir+E:/tasks/quartus/priority_encoder_8to3_parallel_pipe {E:/tasks/quartus/priority_encoder_8to3_parallel_pipe/priority_encoder_8to3_parallel_pipe_tb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  priority_encoder_8to3_parallel_pipe_tb

add wave *
view structure
view signals
run -all
