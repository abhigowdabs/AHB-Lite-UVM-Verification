`define DRIVER_INTF ahb_interface_vh.driver_cb
class ahb_driver extends uvm_driver #(ahb_sequence_item);
`uvm_component_utils(ahb_driver)

ahb_sequence_item tx;
virtual ahb_interface ahb_interface_vh;

// Constructor
function new(string name="ahb_driver",uvm_component parent);
super.new(name,parent);
endfunction

// Build Phase
function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual ahb_interface)::get(this,"","vif",ahb_interface_vh))
begin
`uvm_fatal("DRIVER","Virtual Interface not set")
end
endfunction


// Reset Task
task reset_signals();

@(ahb_interface_vh.driver_cb);

`DRIVER_INTF.haddr   <= '0;
`DRIVER_INTF.hwrite  <= 1'b0;
`DRIVER_INTF.htrans  <= 2'b00;
`DRIVER_INTF.hwdata  <= '0;
`DRIVER_INTF.hburst  <= '0;
`DRIVER_INTF.hsize   <= '0;
`DRIVER_INTF.hprot   <= '0;
endtask

// Run Phase
virtual task run_phase(uvm_phase phase);

wait(ahb_interface_vh.hresetn);
reset_signals();
`uvm_info(get_type_name(),"AHB DRIVER STARTED",UVM_LOW)
forever
begin
seq_item_port.get_next_item(tx);
`uvm_info(get_type_name(),$sformatf("Received TX : ADDR=%0h WRITE=%0b DATA=%0h",tx.haddr,tx.hwrite,tx.hwdata),UVM_HIGH)
driver_logic();
seq_item_port.item_done();
end
endtask

// Driver Logic

task driver_logic();

// Wait until slave becomes ready
while(!`DRIVER_INTF.hreadyout)
@(ahb_interface_vh.driver_cb);

// Address Phase
`DRIVER_INTF.haddr   <= tx.haddr;
`DRIVER_INTF.hwrite  <= tx.hwrite;
`DRIVER_INTF.htrans  <= tx.htrans;
`DRIVER_INTF.hburst  <= tx.hburst;
`DRIVER_INTF.hsize   <= tx.hsize;
`DRIVER_INTF.hprot   <= tx.hprot;

// Data Phase
@(ahb_interface_vh.driver_cb);
if(tx.hwrite)
begin
`DRIVER_INTF.hwdata <= tx.hwdata;
end

// Return to IDLE
`DRIVER_INTF.htrans  <= 2'b00;
endtask
endclass
