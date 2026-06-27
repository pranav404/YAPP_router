/*-----------------------------------------------------------------
File name     : hw_top.sv
Developers    : Kathleen Meade, Brian Dickinson
Created       : 01/04/11
Description   : lab06_vif hardware top module for acceleration
              : Instantiates clock generator and YAPP interface only for testing - no DUT
Notes         : From the Cadence "SystemVerilog Accelerated Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

module hw_top;

  // Clock and reset signals
  logic [31:0]  clock_period;
  logic         run_clock;
  logic         clock;
  logic         reset;

  // YAPP Interface to the DUT
  yapp_if in0(clock, reset);

  //clock and reset interface
  clock_and_reset_if cin0(clock,reset,run_clock,clock_period);

  //HBUS interface
  hbus_if hin0(clock,reset);


  //channel interfaces
  channel_if chin0 (clock,reset);
  channel_if chin1 (clock, reset);
  channel_if chin2 (clock, reset);

  // CLKGEN module generates clock
  clkgen clkgen (
    .clock(clock),
    .run_clock(run_clock),
    .clock_period(clock_period)
  );

  //dut instantiation
  yapp_router dut (
    .reset(reset),
    .clock(clock),
    .error(),
    
    // YAPP interface signals connection
    .in_data(in0.in_data),
    .in_data_vld(in0.in_data_vld),
    .in_suspend(in0.in_suspend),
    
    // Output Channels
    //Channel 0
    .data_0(chin0.data),
    .data_vld_0(chin0.data_vld),
    .suspend_0(chin0.suspend),
    
    //Channel 1
    .data_1(chin1.data),
    .data_vld_1(chin1.data_vld),
    .suspend_1(chin1.suspend),
    
    //Channel 2
    .data_2(chin2.data),
    .data_vld_2(chin2.data_vld),
    .suspend_2(chin2.suspend),
    
    // HBUS Interface Signals
    .haddr(hin0.haddr),
    .hdata(hin0.hdata_w), // Highlighted in image
    .hen(hin0.hen),
    .hwr_rd(hin0.hwr_rd)
);

endmodule
