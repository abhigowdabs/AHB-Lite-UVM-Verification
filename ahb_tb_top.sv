module ahb_tb_top;
//clk decalartion
bit hclk;
bit hresetn;

//clk genration and must initialize the clk
initial hclk = 0;
always #5 hclk=~hclk;

//reset gen
initial begin 
hresetn=0;//assert reset
#20
hresetn=1;//release reset
end

//code related to interface
ahb_interface ahb_interface_h(hclk,hresetn); 

//initialization for starting without x 
initial begin
    ahb_interface_h.haddr      = '0;
    ahb_interface_h.hwdata     = '0;
    ahb_interface_h.hburst     = '0;
    ahb_interface_h.hsize      = '0;
    ahb_interface_h.hprot      = '0;

    ahb_interface_h.hready     = 1'b1;
    ahb_interface_h.htrans     = 2'b00;
    ahb_interface_h.hwrite     = 1'b0;

end

//code related to dut
ahb_lite_slave  ahb_dut(
.hclk(ahb_interface_h.hclk),
.hresetn(ahb_interface_h.hresetn),
.haddr  (ahb_interface_h.haddr),
.hwrite (ahb_interface_h.hwrite),
.htrans (ahb_interface_h.htrans),
.hwdata (ahb_interface_h.hwdata),
.hburst (ahb_interface_h.hburst),
.hsize  (ahb_interface_h.hsize),
.hrdata (ahb_interface_h.hrdata),
.hready (ahb_interface_h.hready),
.hresp  (ahb_interface_h.hresp),
.hreadyout(ahb_interface_h.hreadyout),
.hprot (ahb_interface_h.hprot)
);

//code related to test
initial begin
//first configdb and then run orelse it ends simulation at zero
uvm_config_db#(virtual ahb_interface)::set(uvm_root::get(),"*","vif",ahb_interface_h);


//code related to the plusargs here
if($test$plusargs ("WRITE_ONLY"))begin
run_test("ahb_write_only_test");
end

else if ($test$plusargs ("READ_ONLY"))begin
run_test("ahb_read_only_test");
end

else if ($test$plusargs ("MIXED"))begin
run_test("ahb_mixed_test");
end

else if($test$plusargs("WR_RD"))
begin
   run_test("ahb_write_read_test");
end
end

initial begin
#5000;
$display("TIMEOUT");
$finish;

end
endmodule 
