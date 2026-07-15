class ahb_scoreboard extends uvm_scoreboard;
`uvm_component_utils(ahb_scoreboard)
//Analysis Port
uvm_analysis_imp #(ahb_sequence_item,ahb_scoreboard) scb_port;

//Statistics
int unsigned pass_count;
int unsigned fail_count;

//Reference Memory Model
bit [31:0] mem[int];

//Constructor
function new(string name = "ahb_scoreboard",uvm_component parent);
super.new(name,parent);
endfunction

//Build Phase
function void build_phase(uvm_phase phase);
super.build_phase(phase);
scb_port = new("scb_port",this);
pass_count = 0;
fail_count = 0;
endfunction

//Write Function
function void write(ahb_sequence_item tx);
//Ignore Invalid Transfers
if(!(tx.htrans inside {2'b10,2'b11}))
return;
//Error Response
if(tx.hresp)
begin
`uvm_info(get_type_name(),$sformatf("ERROR RESPONSE : ADDR=%0h",tx.haddr),UVM_LOW)
return;
end
   
// WRITE Transaction
if(tx.hwrite)
begin
mem[tx.haddr[9:2]]= tx.hwdata;
`uvm_info(get_type_name(),$sformatf("WRITE : ADDR=%0h DATA=%0h",tx.haddr,tx.hwdata),UVM_HIGH)
end


// READ Transaction
else
begin
if(mem.exists(tx.haddr[9:2]))
begin
// PASS
if(mem[tx.haddr[9:2]]== tx.hrdata)
begin
pass_count++;
`uvm_info(
get_type_name(),$sformatf("READ PASS : ADDR=%0h EXP=%0h GOT=%0h",tx.haddr,mem[tx.haddr[9:2]],tx.hrdata),UVM_HIGH)
end

// FAIL
else
begin
fail_count++;
`uvm_error(get_type_name(),
$sformatf("READ FAIL : ADDR=%0h EXP=%0h GOT=%0h",tx.haddr,mem[tx.haddr[9:2]],tx.hrdata))
end
end

// Read Before Write
else
begin
`uvm_warning(get_type_name(),$sformatf("READ BEFORE WRITE : ADDR=%0h",tx.haddr))
end
end
endfunction

// Report Phase
function void report_phase(uvm_phase phase);
super.report_phase(phase);
`uvm_info(get_type_name(),$sformatf("\n==================\\nAHB SCOREBOARD REPORT\\n------------\\nPASS COUNT = %0d\\nFAIL COUNT = %0d\\n===================",pass_count,fail_count),UVM_NONE)

if(fail_count == 0)
begin
`uvm_info(get_type_name(),"TEST PASSED",UVM_NONE)
end
else
begin
`uvm_error(get_type_name(),"TEST FAILED")
end
endfunction
endclass
