`define MONITOR_INTF ahb_interface_vh.monitor_cb
class ahb_monitor extends uvm_monitor;
`uvm_component_utils(ahb_monitor)

ahb_sequence_item tx;

virtual ahb_interface ahb_interface_vh;
uvm_analysis_port #(ahb_sequence_item) mon_port;

// Previous Cycle Storage
logic [31:0] haddr_pcv;
logic        hwrite_pcv;
logic [1:0]  htrans_pcv;
logic [2:0]  hburst_pcv;
logic [2:0]  hsize_pcv;
logic [3:0]  hprot_pcv;

logic valid;
logic valid_q;


// Constructor
function new(string name,uvm_component parent);
super.new(name,parent);
mon_port = new("mon_port",this);
endfunction

// Build Phase
function void build_phase(uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db#(virtual ahb_interface)::get(this,"","vif",ahb_interface_vh))
begin
`uvm_fatal("MONITOR","Virtual Interface not set")
end
endfunction

// Run Phase
task run_phase(uvm_phase phase);
valid_q = 0;
forever
begin
@(ahb_interface_vh.monitor_cb);

// Current Cycle Valid Transfer
valid =`MONITOR_INTF.hready && `MONITOR_INTF.htrans[1];
//data phase
if(valid_q)
begin
    tx = ahb_sequence_item::type_id::create("tx");

    tx.haddr  = haddr_pcv;
    tx.hwrite = hwrite_pcv;
    tx.htrans = htrans_pcv;
    tx.hburst = hburst_pcv;
    tx.hsize  = hsize_pcv;
    tx.hprot  = hprot_pcv;

    tx.hready    = `MONITOR_INTF.hready;
    tx.hreadyout = `MONITOR_INTF.hreadyout;
    tx.hresp     = `MONITOR_INTF.hresp;

if(hwrite_pcv)
begin
    tx.hwdata = `MONITOR_INTF.hwdata;
    mon_port.write(tx);
end
else
begin
    #1;
    tx.hrdata = ahb_interface_vh.hrdata;
    mon_port.write(tx);
end

`uvm_info(get_type_name(),
    $sformatf(
    "MONITOR TX : ADDR=%0h WRITE=%0b WDATA=%0h RDATA=%0h",
    tx.haddr,
    tx.hwrite,
    tx.hwdata,
    tx.hrdata),
    UVM_HIGH)
end


// ADDRESS PHASE
if(valid)
begin
haddr_pcv  =`MONITOR_INTF.haddr;
hwrite_pcv =`MONITOR_INTF.hwrite;
htrans_pcv =`MONITOR_INTF.htrans;
hburst_pcv =`MONITOR_INTF.hburst;
hsize_pcv  =`MONITOR_INTF.hsize;
hprot_pcv  =`MONITOR_INTF.hprot;
end

// Save Current Valid
valid_q = valid;
end
endtask
endclass
