
class alu_sequencer extends uvm_sequencer#(alu_sequence_item);
  `uvm_component_utils(alu_sequencer);
  
  
  //constructor 
  function new(string name = "alu_sequencer",uvm_component parent);
    super.new(name,parent);
    `uvm_info("SEQUENCER_CLASS","Inside constructor",UVM_HIGH);
  endfunction : new
  
  //build phase 
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    `uvm_info("SEQUENCER_CLASS","Inside build phase",UVM_HIGH);
    
  endfunction : build_phase
  
  //connect phase
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("SEQUENCER_CLASS","Inside connect phase",UVM_HIGH);
  endfunction : connect_phase
  

  

endclass : alu_sequencer