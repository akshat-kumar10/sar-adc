`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.03.2026 15:34:21
// Design Name: 
// Module Name: sar_controller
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


`timescale 1ns / 1ps

module sar_controller (
    input clk,
    input rst,
    input start,          // Trigger to begin conversion
    input cmp_in,         // From analog comparator (1 if Analog_In > DAC_Out)
    output reg [7:0] dout,// The digital output guess (feeds into the DAC)
    output reg done       // Goes HIGH when the 8-bit conversion is complete
);

    reg [3:0] bit_idx; // To track which of the 8 bits we are testing
    reg [1:0] state;
    
    localparam IDLE = 2'd0, CONVERT = 2'd1, DONE = 2'd2;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            dout <= 8'b0;
            done <= 0;
            bit_idx <= 7;
        end else begin
            case (state)
                IDLE: begin
                    done <= 0;
                    if (start) begin
                        state <= CONVERT;
                        dout <= 8'b1000_0000; // Step 1: Guess the MSB is 1
                        bit_idx <= 7;
                    end
                end
                
                CONVERT: begin
                    // Step 2: Check comparator. If our guess was too high, revert the bit to 0
                    if (cmp_in == 1'b0) begin
                        dout[bit_idx] <= 1'b0; 
                    end
                    
                    // Step 3: Move to the next bit
                    if (bit_idx == 0) begin
                        state <= DONE; // All 8 bits checked
                    end else begin
                        bit_idx <= bit_idx - 1;
                        dout[bit_idx - 1] <= 1'b1; // Set the next bit to 1 to test it
                    end
                end
                
                DONE: begin
                    done <= 1'b1; // Signal that 'dout' now holds the final correct value
                    state <= IDLE;
                end
            endcase
        end
    end

endmodule