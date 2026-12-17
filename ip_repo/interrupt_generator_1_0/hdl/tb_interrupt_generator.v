`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 11:23:55 PM
// Design Name: 
// Module Name: tb_interrupt_generator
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


module tb_interrupt_generator();

parameter clk_period = 20;

reg sys_clk;
reg sys_rst_n;
reg int_en;
reg int_clr;
reg sig_in;
wire int_out;

interrupt_generator uut(
    .sys_clk(sys_clk),
    .sys_rst_n(sys_rst_n),
    .int_en(int_en),
    .int_clr(int_clr),
    .sig_in(sig_in),
    .int_out(int_out)
    );
    
initial begin
    sys_clk = 1'b0;
    forever #(clk_period / 2) sys_clk = ~sys_clk;
end

initial begin
    sys_rst_n = 0;
    int_en = 0;
    int_clr = 0;
    sig_in = 0;
    #1;
    
    // Asserts the reset signal for 5 consectuive clock cycles
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    sys_rst_n = 1;
    repeat (2) @(negedge sys_clk);
    
    // Asserts sig_in for 5 clock cycles while int_en = 1
    int_en = 1;
    sig_in = 1;
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    sig_in = 0;
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    
    // Asserts int_clr
    int_clr = 1;
    @(posedge sys_clk);
    @(negedge sys_clk);
    int_clr = 0;
    repeat (2) @(negedge sys_clk);
    
    // Testing sig_in high until clear interrupt
    sig_in = 1;
    repeat (2) @(negedge sys_clk);
    int_clr = 1;
    @(negedge sys_clk);
    int_clr = 0;
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    sig_in = 0;
    repeat (2) @(posedge sys_clk);
    @(negedge sys_clk);
    
    // Asserts sig_in for 5 clock cycles while int_en = 0
    int_en = 0;
    sig_in = 1;
    repeat (5) @(posedge sys_clk);
    @(negedge sys_clk);
    sig_in = 0;
    repeat (2) @(posedge sys_clk);
    
    $finish;
end
endmodule
