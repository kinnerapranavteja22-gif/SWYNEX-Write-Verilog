`timescale 1ns / 1ps

module digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire controller_out
);

    assign controller_out = (~reset) & enable & input_a & input_b;

endmodule