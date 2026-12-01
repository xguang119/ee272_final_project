// timer device

module timer(
    input logic clk,
    input logic rst,
    input logic CE,
    input logic [9:0] in,
    output logic [9:0] out,
    output logic pulse0,
    output logic pulse1
    );

    logic [1:0] in_ctrl;
    logic [7:0] in_data;

    assign in_ctrl = in[9:8];
    assign in_data = in[7:0];

    logic [63:0] reg0, reg1, reg2, reg3, reg4, reg5, reg6, reg7;
    // reg0[63]    = indicates if timer should accumulate
    // reg0[62]    = indicates if counter is continuous
    // reg0[47:0]  = accumulator
    
    // reg1[47:0]  = phase increment
    
    // reg2[63]    = current state of pulse 0
    // reg2[48:0]  = when greater or equal to reg0 AND
    // reg3[48:0]  = when less than reg0, posedge pulse 0
    
    // reg4[63]    = current state of pulse 1
    // reg4[48:0]  = when greater or equal to reg0 AND
    // reg5[48:0]  = when less than reg0, posedge pulse 1

    // reg6[50:48] = control information
    // reg6[47:0]  = external counter
    
    // reg7[3:0]   = interrupt flags

endmodule


