`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.03.2026 15:35:07
// Design Name: 
// Module Name: tb_sar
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

module tb_sar();

    reg clk;
    reg rst;
    reg start;
    wire cmp_in;
    wire [7:0] dout;
    wire done;

    // The "secret" analog voltage we are trying to measure
    // Let's pretend the analog voltage corresponds to digital 170 (Binary: 10101010)
    reg [7:0] simulated_analog_in = 8'b10101010; 

    // Instantiate our SAR logic
    sar_controller uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .cmp_in(cmp_in),
        .dout(dout),
        .done(done)
    );

    // Mock Comparator Logic: 
    // If the actual analog voltage is higher than the SAR's guess, output 1
    assign cmp_in = (simulated_analog_in >= dout) ? 1'b1 : 1'b0;

    // Clock generator
    always #5 clk = ~clk;

    initial begin
        // Initialize
        clk = 0;
        rst = 1;
        start = 0;
        
        #20;
        rst = 0;
        
        #10;
        start = 1; // Pulse the start signal
        #10;
        start = 0;
        
        // Wait for the 'done' signal to go high
        wait(done == 1'b1);
        
        #50; // Wait a little bit more to see the final result
        $finish;
    end

endmodule