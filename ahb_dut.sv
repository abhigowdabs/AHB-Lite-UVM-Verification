// DUT
module ahb_lite_slave #(
parameter ADDR_WIDTH = 32,
parameter DATA_WIDTH = 32,
parameter DEPTH      = 256
)(
input  logic hclk,
input  logic hresetn,
input  logic [ADDR_WIDTH-1:0] haddr,
input  logic [1:0]            htrans,
input  logic                  hwrite,
input  logic [2:0]            hsize,
input  logic [2:0]            hburst,
input  logic [3:0]            hprot,
input  logic [DATA_WIDTH-1:0] hwdata,
input  logic                  hready,
output logic [DATA_WIDTH-1:0] hrdata,
output logic                  hreadyout,
output logic                  hresp
);

//MEMORY
logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];

// PIPELINE REGISTERS
logic [ADDR_WIDTH-1:0] addr_reg;
logic write_reg;
logic valid_reg;
logic valid_transfer;
integer i;

// VALID TRANSFER
assign valid_transfer = hready && htrans[1];


//ADDRESS PHASE CAPTURE
always_ff @(posedge hclk or negedge hresetn)
begin
    if(!hresetn)
    begin
        addr_reg  <= '0;
        write_reg <= 1'b0;
        valid_reg <= 1'b0;
    end
    else
    begin
        // current transfer becomes next cycle data phase
        valid_reg <= valid_transfer;

        if(valid_transfer)
        begin
            addr_reg  <= haddr;
            write_reg <= hwrite;
        end
    end
end


// DATA PHASE
always_ff @(posedge hclk or negedge hresetn)
begin
    if(!hresetn)
    begin
        hrdata <= '0;

        for(i=0;i<DEPTH;i=i+1)
            mem[i] <= '0;
    end
    else
    begin

        if(valid_reg)
        begin

// WRITE TRANSFER
 if(write_reg)
    begin

 mem[addr_reg[9:2]]  <= hwdata;
   $display( "[%0t] DUT WRITE : ADDR=%h INDEX=%0d DATA=%h", $time, addr_reg, addr_reg[9:2],hwdata);
    end

// READ TRANSFER
 else
    begin

        hrdata = mem[addr_reg[9:2]];

        $display(
        "[%0t] DUT READ : ADDR=%h INDEX=%0d DATA=%h",
        $time,
        addr_reg,
        addr_reg[9:2],
        mem[addr_reg[9:2]]);

    end

end

// keep previous read data
     //   else
     //   begin
     //       hrdata <= hrdata;
     //   end

    end
end


//RESPONSE SIGNALS
assign hreadyout = 1'b1;   // zero wait state
assign hresp     = 1'b0;   // always OKAY response
endmodule
