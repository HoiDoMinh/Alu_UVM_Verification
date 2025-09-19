//object class

class alu_sequence_item extends uvm_sequence_item;
  `uvm_object_utils(alu_sequence_item);
  //instantiation 
  //input 
  rand logic reset;
  rand logic [7:0] a,b;
  rand logic [3:0] op_code;
  //output 
  logic [7:0] result;
  bit carry_out;
 
  //default constraint 
  constraint input1_c {a inside {[10:20];}
  constraint input2_c {b inside {[1:10];}
  constraint op_code_c {op_code inside {0,1,2,3} ;}
                       
                       
                       

                       
  
  //construction 
  function new(string name = "alu_sequence_item");
    super.new(name);
  endfunction
  
  
  
  
endclass : alu_sequence_item