`timescale 1ns/1ps
import uvm_pkg::*;
`include "uvm_macros.svh"

`include "interface.sv"
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"

module top;

  // clock signal
  logic clock;

  // interface instance
  alu_interface intf(.clock(clock));

  // DUT instantiation
  alu dut (
    .clock    (intf.clock),
    .reset    (intf.reset),
    .A        (intf.a),
    .B        (intf.b),
    .ALU_Sel  (intf.op_code),
    .ALU_Out  (intf.result),
    .CarryOut (intf.carry_out)
  );

  // set interface for UVM components
  initial begin
    uvm_config_db#(virtual alu_interface)::set(null, "*", "vif", intf);
  end

  // start the test
  initial begin
    run_test("alu_test");
  end

  // clock generation
  initial begin
    clock = 0;
    forever #2 clock = ~clock;  // 4ns clock period
  end

  // maximum simulation time
  initial begin
    #5000;
    $display("Simulation timeout!");
    $fatal;
  end

  // waveform dump
  initial begin
    $dumpfile("d.vcd");
    $dumpvars(0, top);
  end

endmodule : top
