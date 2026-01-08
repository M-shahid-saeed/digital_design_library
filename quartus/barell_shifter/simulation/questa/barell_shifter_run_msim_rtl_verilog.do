transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+E:/tasks/quartus/barell_shifter {E:/tasks/quartus/barell_shifter/barell_shifter.sv}

