class ahb_agent extends uvm_agent;
`uvm_component_utils(ahb_agent)

ahb_driver     ahb_driver_h;
ahb_monitor    ahb_monitor_h;
ahb_sequencer  ahb_sequencer_h;


//Constructor
function new(string name = "ahb_agent",uvm_component parent);
super.new(name,parent);
endfunction
  
// Build Phase
function void build_phase(uvm_phase phase);
super.build_phase(phase);
`uvm_info(get_type_name(),"Building AHB Agent",UVM_LOW)
ahb_monitor_h =ahb_monitor::type_id::create("ahb_monitor_h",this);
// Active Agent Components
if(get_is_active() == UVM_ACTIVE)
begin
ahb_driver_h =ahb_driver::type_id::create("ahb_driver_h",this);
ahb_sequencer_h =ahb_sequencer::type_id::create("ahb_sequencer_h",this);
end
endfunction

// Connect Phase
function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
if(get_is_active() == UVM_ACTIVE)
begin
ahb_driver_h.seq_item_port.connect(ahb_sequencer_h.seq_item_export);
`uvm_info(get_type_name(),"Driver and Sequencer Connected",UVM_LOW)
end
endfunction
endclass
