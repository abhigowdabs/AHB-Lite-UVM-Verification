interface ahb_interface(input logic hclk,hresetn);
//address and control
logic  [31:0] haddr;
logic  [1:0] htrans;
logic [2:0] hburst;
logic [2:0] hsize;
logic  hwrite;
logic [3:0]hprot;
//data
logic [31:0]hwdata;
logic [31:0]hrdata;

//response 
logic hready;
logic hreadyout;
logic hresp;

//driver clk block
clocking driver_cb @(posedge hclk);
default input #1step output #0;
output haddr;
output hwrite;
output htrans;
output hwdata;
output hburst;
output hsize;
output hprot;

input hreadyout;
input hready; 
input hrdata; 
input hresp;
endclocking



//monitor clk block
clocking monitor_cb @(posedge hclk);
default input #1step;
input haddr;
input hwrite;
input htrans;
input hburst;
input hsize ;
input hprot ;
input hreadyout;
input hwdata;
input hready; 
input hrdata; 
input hresp;
endclocking

//modport
modport DRIVER (clocking driver_cb , input hclk ,hresetn);
modport MONITOR(clocking monitor_cb , input hclk ,hresetn);

endinterface 
