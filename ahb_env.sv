class ahb_env extends uvm_env;
`uvm_component_utils(ahb_env)

ahb_agent       ahb_agent_h;
ahb_scoreboard  ahb_scoreboard_h;

//constructor
function new(string name = "ahb_env",uvm_component parent);
super.new(name,parent);
endfunction


//Build Phase
function void build_phase(uvm_phase phase);
super.build_phase(phase);
`uvm_info(get_type_name(),"Building AHB Environment",UVM_LOW)
ahb_agent_h =ahb_agent::type_id::create("ahb_agent_h",this);
ahb_scoreboard_h =ahb_scoreboard::type_id::create("ahb_scoreboard_h",this);
endfunction


//connect Phase
function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
//Monitor -> Scoreboard
ahb_agent_h.ahb_monitor_h.mon_port.connect(ahb_scoreboard_h.scb_port);
`uvm_info(get_type_name(),"Monitor connected to Scoreboard",UVM_LOW)
endfunction
endclass
