//object class

class alu_base_sequence extends uvm_sequence;
  `uvm_object_utils(alu_base_sequence);
  
 
  alu_sequence_item reset_pkt;
  
  //constructor 
  function new(string name = "alu_base_sequence");
    super.new(name);
    `uvm_info("BASE SEQUENCER","Inside constructor",UVM_HIGH);
  endfunction : new
  
  //body task
  task body();
    `uvm_info("BASE SEQUENCER","Inside body task",UVM_HIGH);
    reset_pkt = alu_sequence_item::type_id::create("reset pkt");
    
    start_item(reset_pkt);
    reset_pkt.randomize() with {reset==1;};
    finish_item(reset_pkt);
    
    
    
    
    
  endtask : body
  
  
  
endclass : alu_base_sequence 

class alu_test_sequence extends alu_base_sequence;
  `uvm_object_utils(alu_test_sequence);
   alu_sequence_item item;

  
  
  //constructor 
  function new(string name = "alu_test_sequence");
    super.new(name);
    `uvm_info("TEST_SEQ", "Inside Constructor!", UVM_HIGH);
  end function : new
      
  //body task
  task body();
    `uvm_info("BASE SEQUENCER","Inside body task",UVM_HIGH);
    item = alu_sequence_item::type_id::create("item");
    
    start_item(item);
    reset_pkt.randomize() with {reset==0;};
    finish_item(item);
    
  endtask : body
  
  
  
endclass: alu_test_sequence