`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.02.2026 15:09:38
// Design Name: 
// Module Name: ven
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

module ven (
    input clk,
    input rst,
    input coin5,
    input coin10,
    input buy,

    output reg dispense,
    output reg [7:0] balance
);

    // FSM States
    typedef enum reg [1:0] {
        IDLE = 2'b00,
        ACCEPT = 2'b01,
        DISPENSE = 2'b10
    } state_t;

    state_t state, next_state;

    parameter PRICE = 8'd15;

    // State Register
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            balance <= 8'd0;
        end else begin
            state <= next_state;

            // Coin insertion
            if (coin5)
                balance <= balance + 8'd5;
            else if (coin10)
                balance <= balance + 8'd10;

            // Reset balance after dispense
            if (state == DISPENSE)
                balance <= 8'd0;
        end
    end

    // Next State Logic
    always @(*) begin
        dispense = 1'b0;
        next_state = state;

        case (state)
            IDLE: begin
                if (coin5 || coin10)
                    next_state = ACCEPT;
            end

            ACCEPT: begin
                if (buy && balance >= PRICE)
                    next_state = DISPENSE;
            end

            DISPENSE: begin
                dispense = 1'b1;
                next_state = IDLE;
            end
        endcase
    end

endmodule