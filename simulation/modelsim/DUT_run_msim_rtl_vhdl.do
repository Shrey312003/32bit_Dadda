transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {D:/sem5/VLsi/hw4/Assignment4/Assignment4/components.vhd}
vcom -93 -work work {D:/sem5/VLsi/hw4/Assignment4/Assignment4/brentkung.vhd}
vcom -93 -work work {D:/sem5/VLsi/hw4/Assignment4/Assignment4/DUT.vhdl}
vcom -93 -work work {D:/sem5/VLsi/hw4/Assignment4/Assignment4/Dadda_MAC.vhdl}

vcom -93 -work work {D:/sem5/VLsi/hw4/Assignment4/Assignment4/Testbench.vhdl}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L fiftyfivenm -L rtl_work -L work -voptargs="+acc"  Testbench

add wave *
view structure
view signals
run -all
