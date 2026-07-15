// Base Sequence
class ahb_base_sequence extends uvm_sequence #(ahb_sequence_item);
`uvm_object_utils(ahb_base_sequence)

int unsigned repeat_count = 10;
ahb_sequence_item ahb_sequence_item_h;

//constructor
function new(string name="ahb_base_sequence");
super.new(name);
endfunction
endclass

//WRITE only sequence

class ahb_write_only_sequence extends ahb_base_sequence;
`uvm_object_utils(ahb_write_only_sequence)

//constructor  
function new(string name="ahb_write_only_sequence");
super.new(name);
endfunction

virtual task body();
repeat(repeat_count)
begin
ahb_sequence_item_h=ahb_sequence_item::type_id::create("ahb_sequence_item_h");
start_item(ahb_sequence_item_h);
if(!ahb_sequence_item_h.randomize() with{ hwrite == 1;})
begin
`uvm_error(get_type_name(),"WRITE transaction randomization failed")
end
finish_item(ahb_sequence_item_h);
end
endtask
endclass


//READ only sequence

class ahb_read_only_sequence extends ahb_base_sequence;
`uvm_object_utils(ahb_read_only_sequence)


function new(string name="ahb_read_only_sequence");
super.new(name);
endfunction

virtual task body();
repeat(repeat_count)
begin

ahb_sequence_item_h=ahb_sequence_item::type_id::create("ahb_sequence_item_h");
start_item(ahb_sequence_item_h);
if(!ahb_sequence_item_h.randomize() with{ hwrite == 0;})
begin
`uvm_error(get_type_name(),"READ transaction randomization failed")
end
finish_item(ahb_sequence_item_h);
end
endtask
endclass

//MIXED sequence 

class ahb_mixed_sequence extends ahb_base_sequence;
`uvm_object_utils(ahb_mixed_sequence)

function new(string name="ahb_mixed_sequence");
super.new(name);
endfunction

virtual task body();
repeat(repeat_count)
begin

ahb_sequence_item_h=ahb_sequence_item::type_id::create("ahb_sequence_item_h");
start_item(ahb_sequence_item_h);
if(!ahb_sequence_item_h.randomize() with{ hwrite dist {0:=50,1:=50};})
begin
`uvm_error(get_type_name(),"MIXED transaction randomization failed")
end
finish_item(ahb_sequence_item_h);
end
endtask
endclass

// WRITE READ Sequence

class ahb_write_read_sequence extends ahb_base_sequence;
`uvm_object_utils(ahb_write_read_sequence)

bit [31:0] saved_addr;
bit [2:0]  saved_size;

function new(string name="ahb_write_read_sequence");
super.new(name);
endfunction

virtual task body();
repeat(repeat_count)
begin
// WRITE
ahb_sequence_item_h=ahb_sequence_item::type_id::create("wr_tx");

start_item(ahb_sequence_item_h);
if(!ahb_sequence_item_h.randomize() with{hwrite == 1;})
begin
`uvm_error(get_type_name(),"WRITE randomization failed")
end

saved_addr = ahb_sequence_item_h.haddr;
saved_size = ahb_sequence_item_h.hsize;
finish_item(ahb_sequence_item_h);

// READ with same location

ahb_sequence_item_h=ahb_sequence_item::type_id::create("rd_tx");
start_item(ahb_sequence_item_h);
if(!ahb_sequence_item_h.randomize() with{
  hwrite == 0;
  haddr  == local::saved_addr;
  hsize  == local::saved_size;
})
begin
`uvm_error(get_type_name(),"READ randomization failed")
end
finish_item(ahb_sequence_item_h);
end
endtask
endclass	
	
	
	
	
	

