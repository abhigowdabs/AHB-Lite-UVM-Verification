//base test
class ahb_base_test extends uvm_test;
`uvm_component_utils(ahb_base_test)

//constructor
function new(string name="ahb_base_test",uvm_component parent=null);
super.new(name , parent);
endfunction

ahb_env ahb_env_h;

//build phase
function void build_phase(uvm_phase  phase);
super.build_phase(phase);
ahb_env_h=ahb_env::type_id::create("ahb_env_h",this);
endfunction

//task run();
//ahb_env_h.run();
//endtask

//eoe
function void end_of_elaboration_phase(uvm_phase  phase);
super.end_of_elaboration_phase(phase);
uvm_top.print_topology();
endfunction
endclass 

//child classes (diffrent test cases)
class ahb_write_read_test extends ahb_base_test ;
`uvm_component_utils(ahb_write_read_test)

//constructor 
function new(string name="ahb_write_read_test",uvm_component parent=null);
super.new(name,parent);
endfunction

ahb_write_read_sequence ahb_write_read_sequence_h;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
ahb_write_read_sequence_h = ahb_write_read_sequence::type_id::create("ahb_write_read_sequence_h",this);
endfunction

//run phase
task run_phase(uvm_phase phase);
phase.raise_objection(this);
ahb_write_read_sequence_h.start(ahb_env_h.ahb_agent_h.ahb_sequencer_h);
#20;
phase.drop_objection(this);
endtask
endclass

//write only
class ahb_write_only_test extends ahb_base_test;
`uvm_component_utils(ahb_write_only_test)

//constructor 
function new(string name="ahb_write_only_test",uvm_component parent=null);
super.new(name,parent);
endfunction

ahb_write_only_sequence ahb_write_only_sequence_h;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
ahb_write_only_sequence_h= ahb_write_only_sequence::type_id::create("ahb_write_only_sequence_h",this);
endfunction

//run phase
task run_phase(uvm_phase phase);
phase.raise_objection(this);
ahb_write_only_sequence_h.start(ahb_env_h.ahb_agent_h.ahb_sequencer_h);
#20;
phase.drop_objection(this);
endtask
endclass

//read only 
class ahb_read_only_test extends ahb_base_test;
`uvm_component_utils(ahb_read_only_test)

//constructor 
function new(string name="ahb_read_only_test",uvm_component parent=null);
super.new(name,parent);
endfunction

ahb_read_only_sequence ahb_read_only_sequence_h;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
ahb_read_only_sequence_h= ahb_read_only_sequence::type_id::create("ahb_read_only_sequence_h",this);
endfunction

//run phase
task run_phase(uvm_phase phase);
phase.raise_objection(this);
ahb_read_only_sequence_h.start(ahb_env_h.ahb_agent_h.ahb_sequencer_h);
#20;
phase.drop_objection(this);
endtask
endclass

//mixed test
class ahb_mixed_test extends ahb_base_test;
`uvm_component_utils(ahb_mixed_test)

//constructor 
function new(string name="ahb_mixed_test",uvm_component parent=null);
super.new(name,parent);
endfunction

ahb_mixed_sequence ahb_mixed_sequence_h;

function void build_phase(uvm_phase phase);
super.build_phase(phase);
ahb_mixed_sequence_h= ahb_mixed_sequence::type_id::create("ahb_mixed_sequence_h",this);
endfunction

//run phase
task run_phase(uvm_phase phase);
phase.raise_objection(this);
ahb_mixed_sequence_h.start(ahb_env_h.ahb_agent_h.ahb_sequencer_h);
#20;
phase.drop_objection(this);
endtask
endclass



