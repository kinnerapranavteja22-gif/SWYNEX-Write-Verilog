`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.12.2026 17:41:45
// Design Name: 
// Module Name: digital_controller1_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module digital_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire controller_out;

    integer i;
    integer errors;

    reg [4:0] test_data [0:15];

    // Instantiate the design
    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .controller_out(controller_out)
    );

    initial begin

        errors = 0;

        // Test cases from practice-data.csv
        // Format: reset, enable, A, B, expected_output

        test_data[0]  = 5'b00000;
        test_data[1]  = 5'b00010;
        test_data[2]  = 5'b00100;
        test_data[3]  = 5'b00110;
        test_data[4]  = 5'b01000;
        test_data[5]  = 5'b01010;
        test_data[6]  = 5'b01100;
        test_data[7]  = 5'b01111;
        test_data[8]  = 5'b10000;
        test_data[9]  = 5'b10010;
        test_data[10] = 5'b10100;
        test_data[11] = 5'b10110;
        test_data[12] = 5'b11000;
        test_data[13] = 5'b11010;
        test_data[14] = 5'b11100;
        test_data[15] = 5'b11110;

        $display("Digital Controller Simulation Started");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b}
                = test_data[i][4:1];

            #10;

            if (controller_out !== test_data[i][0]) begin

                $display("FAIL: Test %0d | Expected=%b Actual=%b",
                         i+1, test_data[i][0], controller_out);

                errors = errors + 1;

            end
            else begin

                $display("PASS: Test %0d | Output=%b",
                         i+1, controller_out);

            end

        end

        $display("--------------------------------");
        $display("Total Tests  : 16");
        $display("Passed Tests : %0d", 16-errors);
        $display("Failed Tests : %0d", errors);
        $display("--------------------------------");

        $finish;

    end

endmodule
