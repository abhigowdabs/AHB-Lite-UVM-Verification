//import uvm_pkg::*;//this import all uvm base clases
//`include "uvm_macros.svh"//for uvm_macros
////uvm_files
//
////assertion and cov
//`include "ahb_assert_checker.sv"
//`include "ahb_cov_collector.sv"
//`include "ahb_bind_all.sv"
//
////intf
//`include "ahb_interface.sv"
//
////uvm files 
//`include "ahb_sequence_item.sv"
//`include "ahb_sequence.sv"
//`include "ahb_sequencer.sv"
//`include "ahb_driver.sv"
//`include "ahb_monitor.sv"
//`include "ahb_agent.sv"
//`include "ahb_scoreboard.sv"
//`include "ahb_env.sv"
//`include "ahb_test.sv"
//
////dut and top
//`include "ahb_dut.sv"
//`include "ahb_tb_top.sv"



import uvm_pkg::*;
`include "uvm_macros.svh"

`include "ahb_interface.sv"

`include "ahb_assert_checker.sv"
`include "ahb_cov_collector.sv"

`include "ahb_sequence_item.sv"
`include "ahb_sequence.sv"
`include "ahb_sequencer.sv"
`include "ahb_driver.sv"
`include "ahb_monitor.sv"
`include "ahb_agent.sv"
`include "ahb_scoreboard.sv"
`include "ahb_env.sv"
`include "ahb_test.sv"

`include "ahb_dut.sv"

// bind AFTER DUT definition
`include "ahb_bind_all.sv"

`include "ahb_tb_top.sv"

