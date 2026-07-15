module ahb_assert_checker #(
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

// Default Clocking and Reset
default clocking ahb_assert_cb @(posedge hclk);
endclocking
default disable iff(!hresetn);

//Assertion Macro
`define AHB_ASSERT(NAME,PROP,MSG) \
NAME : assert property(PROP)      \
else $error("[%0t] %s",$time,MSG)

	
// 1. Address & Control Stable During Wait States
property addr_stable_p;
(htrans[1] && !hready) |=>$stable({haddr,htrans,hwrite,hsize,hburst,hprot});
endproperty


// 2. Write Data Should Not Be X/Z
property write_data_valid_p;
(hwrite && htrans[1] && hready) |=> !$isunknown(hwdata);
endproperty


// 3. SEQ Must Follow NONSEQ/SEQ
property seq_after_valid_p;
(htrans == 2'b11) |-> ($past(htrans inside {2'b10,2'b11}));
endproperty

// 4. HSIZE Valid For 32-bit Bus
property hsize_valid_p;
(htrans[1]) |-> (hsize <= 3'b010);
endproperty

// 5. Halfword Address Alignment
property halfword_align_p;
(htrans[1] && hsize == 3'b001) |-> (haddr[0] == 0);
endproperty

// 6. Word Address Alignment
property word_align_p;
(htrans[1] &&hsize == 3'b010) |-> (haddr[1:0] == 0);
endproperty

// 7. Address Should Not Be X/Z
property addr_known_p;
(htrans[1]) |-> !$isunknown(haddr);
endproperty

// 8. HTRANS Should Not Be X/Z
property htrans_known_p;
disable iff(!hresetn)
hready |-> !$isunknown(htrans);
endproperty


// 9. HWRITE Should Not Be X/Z
property hwrite_known_p;
disable iff(!hresetn)
hready |-> !$isunknown(hwrite);
endproperty


// 10. HRESP Valid Only During Transfer
property hresp_valid_p;
hresp |-> htrans[1];
endproperty


// Assertions
`AHB_ASSERT( A1, addr_stable_p, "AHB : Address/Control changed during wait state");
`AHB_ASSERT( A2, write_data_valid_p, "AHB : Invalid write data detected");
`AHB_ASSERT( A3, seq_after_valid_p, "AHB : SEQ transfer without previous valid transfer");
`AHB_ASSERT( A4, hsize_valid_p, "AHB : Invalid HSIZE for 32-bit bus");
`AHB_ASSERT( A5, halfword_align_p, "AHB : Halfword alignment error");
`AHB_ASSERT( A6, word_align_p, "AHB : Word alignment error");
`AHB_ASSERT( A7, addr_known_p, "AHB : HADDR contains X/Z");
`AHB_ASSERT( A8, htrans_known_p, "AHB : HTRANS contains X/Z");
`AHB_ASSERT( A9, hwrite_known_p, "AHB : HWRITE contains X/Z");
`AHB_ASSERT( A10, hresp_valid_p, "AHB : HRESP asserted without valid transfer");
`undef AHB_ASSERT
endmodule
