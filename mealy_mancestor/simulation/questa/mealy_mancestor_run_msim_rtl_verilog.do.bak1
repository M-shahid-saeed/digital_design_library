transcript on
if ![file isdirectory mealy_mancestor_iputf_libs] {
	file mkdir mealy_mancestor_iputf_libs
}

if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

###### Libraries for IPUTF cores 
###### End libraries for IPUTF cores 
###### MIF file copy and HDL compilation commands for IPUTF cores 


vlog "E:/mealy_mancestor/pll_down_sim/pll_down.vo"

vlog -sv -work work +incdir+E:/mealy_mancestor {E:/mealy_mancestor/mealy_mancestor.sv}

vlog -sv -work work +incdir+E:/mealy_mancestor {E:/mealy_mancestor/mealy_mancestortb.sv}

vsim -t 1ps -L altera_ver -L lpm_ver -L sgate_ver -L altera_mf_ver -L altera_lnsim_ver -L cyclonev_ver -L cyclonev_hssi_ver -L cyclonev_pcie_hip_ver -L rtl_work -L work -voptargs="+acc"  mealy_mancestortb

add wave *
view structure
view signals
run -all
