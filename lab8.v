`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 09:42:49 AM
// Design Name: 
// Module Name: RAM8bit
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


//8 bit data width, 8 different addresses
module RAM8bit(clk, rst, write_en, address, w_data, r_data);

parameter DATA_W = 8;
parameter ADDR_W = 3;
parameter SIZE = 8;   //2^ADDR_W = 8

input clk,rst,write_en;
input [ADDR_W-1:0]address;
input [DATA_W-1:0]w_data;
output reg [DATA_W-1:0]r_data;

reg[DATA_W-1:0] mem[0:SIZE-1];  //8 8-bit memory addresses
integer i;

always @(*) begin   //asynchronous read
    r_data = mem[address];
end

always @(posedge clk) begin     //synchronous write
    if(rst) begin
        for(i=0; i<SIZE; i=i+1) 
            mem[i] <= 0;
    end else begin
        if(write_en)
            mem[address] <= w_data;
    end
end
endmodule


//4 bit data width, 8 different addressses
module ROM4bit(input [2:0]address, output reg [3:0]data);

always @(*) begin
    case(address)
        3'd0: data = 4'b1101;
        3'd1: data = 4'b0010;
        3'd2: data = 4'b1001;
        3'd3: data = 4'b1010;
        3'd4: data = 4'b1111;
        3'd5: data = 4'b1000;
        3'd6: data = 4'b0111;
        3'd7: data = 4'b1011;
    endcase
end
endmodule
