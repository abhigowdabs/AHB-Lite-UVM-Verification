vlog -work work -vopt -sv -stats=none {C:/Users/bsabh/OneDrive/Desktop/AHB/UVM FINAL/ahb_top.svh}
vsim -voptargs=+acc work.ahb_tb_top +WRITE_ONLY 
add wave -position insertpoint sim:/ahb_tb_top/ahb_interface_h/*
run -all
