class ahb_sequence_item extends uvm_sequence_item;

// address phase signals
rand bit [31:0] haddr;
rand bit hwrite;
rand bit [1:0] htrans;
rand bit [2:0] hburst;
rand bit [2:0] hsize;
rand bit [3:0] hprot;

//data phase signals
rand bit [31:0]hwdata;
bit [31:0]hrdata;

//response
bit hready;
bit hresp;
bit hreadyout;
	
//burst control
rand int burst_length;

//constraints 

// Valid transfer types
constraint valid_htrans { htrans == 2'b10; }
//constraint valid_htrans { htrans dist { 2'b10 := 80, 2'b11 := 20 };}

// Valid burst types
constraint valid_hburst {hburst inside {3'b000 , 3'b001 , 3'b010 ,3'b011} ;}//single ,incr,wrap4,incr4

// Valid transfer sizes
constraint valid_hsize  {hsize  inside {3'b000 , 3'b001, 3'b010} ;}//byte,halfword,word

// Address Alignment
constraint addr_align   {if(hsize == 3'b001) haddr[0] == 0;
			 if(hsize == 3'b010) haddr[1:0] == 0 ;}

//address range 
constraint addr_range  { haddr[31:10] == 0; }

// Valid protection values
constraint valid_hprot { hprot inside {[0:15]}; }

//burst length
constraint burst_len
  {if(hburst == 3'b000) burst_length == 1;
   if(hburst == 3'b001) burst_length inside {[2:16]};
   if(hburst == 3'b010) burst_length == 4;
   if(hburst == 3'b011) burst_length == 4;
  }	

//factory registration 
`uvm_object_utils_begin(ahb_sequence_item)

`uvm_field_int(haddr , UVM_ALL_ON)
`uvm_field_int(hwrite, UVM_ALL_ON)
`uvm_field_int(htrans, UVM_ALL_ON)
`uvm_field_int(hburst, UVM_ALL_ON)
`uvm_field_int(hsize , UVM_ALL_ON)
`uvm_field_int(hprot , UVM_ALL_ON)
`uvm_field_int(hwdata, UVM_ALL_ON)
`uvm_field_int(hrdata, UVM_ALL_ON)
`uvm_field_int(hready, UVM_ALL_ON)
`uvm_field_int(hreadyout , UVM_ALL_ON)
`uvm_field_int(hresp , UVM_ALL_ON)
`uvm_field_int(burst_length, UVM_ALL_ON)
`uvm_object_utils_end

//constructor
function new (string name="ahb_sequence_item");
super.new(name);
endfunction

endclass


