`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/29/2025 11:40:09 AM
// Design Name: 
// Module Name: lab8_tb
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


module RAM8bit_tb();

reg clk, rst, write_en;
reg [2:0]address;
reg [7:0]w_data;
wire [7:0]r_data;

RAM8bit dut(.clk(clk), .rst(rst), .write_en(write_en), .address(address), 
               .w_data(w_data), .r_data(r_data));

initial begin
    clk = 0;
    rst = 1;
    write_en = 0;
    address = 0;
    w_data = 0;
    #12 rst = 0;
end
always #5 clk = ~clk;

initial begin
    #20 address = 1;
    #10 write_en = 1; w_data = 8'b10101010; //write to address 1
    #10 address = 5; w_data = 8'b00001111;  //write to address 5
    #10 write_en = 0; address = 1; //read address 1
    #10 write_en = 1; w_data = 8'b11111111; //overwrite address 1
    #10 write_en = 0;   //read address 1
    #10 address = 5;
    #10 $finish;
end
endmodule



module ROM4bit_tb();

reg [2:0]address;
wire [3:0]data;

ROM4bit dut(.address(address), .data(data));

initial begin
    address = 0;
    #10 address = 1;
    #10 address = 2;
    #10 address = 3;
    #10 address = 4;
    #10 address = 5;
    #10 address = 6;
    #10 address = 7;
    #10 $finish;
end
endmodule
