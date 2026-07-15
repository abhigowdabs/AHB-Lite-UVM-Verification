vlog -work work -vopt -sv -stats=none {C:/Users/bsabh/OneDrive/Desktop/AHB/UVM FINAL/ahb_top.svh}
vsim -voptargs=+acc work.ahb_tb_top +WRITE_ONLY -l write_only.log ; run -all
vsim -voptargs=+acc work.ahb_tb_top +READ_ONLY -l read_only.log ; run -all
vsim -voptargs=+acc work.ahb_tb_top +MIXED -l mixed.log ; run -all



vsim -voptargs=+acc work.ahb_tb_top +WR_RD -l wr_rd.log

add wave -position insertpoint sim:/ahb_tb_top/ahb_interface_h/*
run -all
