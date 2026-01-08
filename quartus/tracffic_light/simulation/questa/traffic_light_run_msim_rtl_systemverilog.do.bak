transcript on
if ![file isdirectory traffic_light_iputf_libs] {
	file mkdir traffic_light_iputf_libs
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 


vlog "E:/tasks/quartus/tracffic_light/pll_sim/pll.vo"

vlog -sv -work work +incdir+E:/tasks/quartus/tracffic_light {E:/tasks/quartus/tracffic_light/traffic_light.sv}

vlog -sv -work work +incdir+E:/tasks/quartus/tracffic_light {E:/tasks/quartus/tracffic_light/traffic_light_tb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  traffic_light_tb

add wave *
view structure
view signals
run -all
