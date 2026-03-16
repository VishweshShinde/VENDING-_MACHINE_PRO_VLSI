`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.02.2026 15:11:14
// Design Name: 
// Module Name: ven_tb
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


module ven_tb;

    reg clk = 0;
    reg rst;
    reg coin5, coin10, buy;
    wire dispense;
    wire [7:0] balance;

    ven dut (
        .clk(clk),
        .rst(rst),
        .coin5(coin5),
        .coin10(coin10),
        .buy(buy),
        .dispense(dispense),
        .balance(balance)
    );

    always #5 clk = ~clk;

    initial begin
        rst = 1;
        coin5 = 0; coin10 = 0; buy = 0;
        #20 rst = 0;

        #10 coin10 = 1; #10 coin10 = 0;
        #10 coin5 = 1;  #10 coin5 = 0;
        #10 buy = 1;    #10 buy = 0;

        #50 $finish;
    end

endmodule
