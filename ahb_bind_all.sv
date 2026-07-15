//binding assertion to dut without modifying dut
bind ahb_lite_slave ahb_assert_checker #(.ADDR_W(32), .DATA_W(32))

//instance name 
ahb_assert_i(
.hclk(hclk),
.hresetn(hresetn),
.haddr  (ahb_interface_h.haddr),
.hwrite (ahb_interface_h.hwrite),
.htrans (ahb_interface_h.htrans),
.hwdata (ahb_interface_h.hwdata),
.hburst (ahb_interface_h.hburst),
.hsize  (ahb_interface_h.hsize),
.hprot  (ahb_interface_h.hprot),
.hrdata (ahb_interface_h.hrdata),
.hready (ahb_interface_h.hready),
.hresp  (ahb_interface_h.hresp)
);


//binding ccoverage to dut without modifying dut

bind ahb_lite_slave ahb_cov_collector  #(.ADDR_W(32), .DATA_W(32))

ahb_cov_i(
.hclk(hclk),
.hresetn(hresetn),
.haddr  (ahb_interface_h.haddr),
.hwrite (ahb_interface_h.hwrite),
.htrans (ahb_interface_h.htrans),
.hwdata (ahb_interface_h.hwdata),
.hburst (ahb_interface_h.hburst),
.hsize  (ahb_interface_h.hsize),
.hprot  (ahb_interface_h.hprot),
.hrdata (ahb_interface_h.hrdata),
.hready (ahb_interface_h.hready),
.hresp  (ahb_interface_h.hresp)
);

