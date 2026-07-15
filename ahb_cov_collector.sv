module ahb_cov_collector #(
parameter int ADDR_W = 32,
parameter int DATA_W = 32
)(
input logic             hclk,
input logic             hresetn,
input logic [ADDR_W-1:0]haddr,
input logic [DATA_W-1:0]hwdata,
input logic [DATA_W-1:0]hrdata,
input logic [2:0]       hburst,
input logic [3:0]       hprot,
input logic [2:0]       hsize,
input logic [1:0]       htrans,
input logic             hwrite,
input logic             hresp,
input logic             hready
);
//Default Clocking
default clocking ahb_cov_cb @(posedge hclk);
endclocking

//Wait State Counter
int unsigned wait_cycles;
always_ff @(posedge hclk or negedge hresetn)
begin
if(!hresetn)
wait_cycles <= 0;
else if(htrans[1] && !hready)
wait_cycles <= wait_cycles + 1;
else
wait_cycles <= 0;
end

// Functional Coverage

covergroup ahb_cg @(posedge hclk);
option.per_instance = 1;

//READ/WRITE
cp_rw : coverpoint hwrite
iff(htrans[1] && hready){bins read  = {0}; bins write = {1};}

// HTRANS
cp_trans : coverpoint htrans
{     bins idle   = {2'b00};
      bins busy   = {2'b01};
      bins nonseq = {2'b10};
      bins seq    = {2'b11};
}

// HBURST
cp_burst : coverpoint hburst iff(htrans[1] && hready)
{
    bins single = {3'b000};
    bins incr   = {3'b001};
    bins wrap4  = {3'b010};
    bins incr4  = {3'b011};
}
// HSIZE
cp_size : coverpoint hsize
iff(htrans[1] && hready)
{
bins byte_bin = {3'b000};
bins half_bin = {3'b001};
bins word_bin = {3'b010};
illegal_bins invalid ={[3'b011:3'b111]};
}

// ADDRESS COVERAGE
cp_addr : coverpoint haddr[9:2]
iff(htrans[1] && hready)
{
bins low_addr[]  = {[0:63]};
bins mid_addr[]  = {[64:127]};
bins high_addr[] = {[128:255]};
}

// RESPONSE
cp_resp : coverpoint hresp
iff(htrans[1] && hready)
{
bins okay = {0};
bins error = {1};
}

// WAIT STATES
cp_wait : coverpoint wait_cycles
{
bins nowait = {0};
bins w1     = {1};
bins w2     = {2};
bins w3plus = {[3:$]};
}


// Cross Coverage
cross_rw_wait      : cross cp_rw, cp_wait;
cross_rw_size      : cross cp_rw, cp_size;
cross_rw_addr      : cross cp_rw, cp_addr;
cross_rw_resp      : cross cp_rw, cp_resp;
cross_rw_burst     : cross cp_rw, cp_burst;
cross_size_addr    : cross cp_size, cp_addr;
cross_burst_trans  : cross cp_burst, cp_trans;
cross_resp_trans   : cross cp_resp, cp_trans;
endgroup

//Create Covergroup
ahb_cg cg;
initial
begin
cg = new();
end
endmodule
