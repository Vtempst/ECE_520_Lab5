`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:16:33 PM
// Design Name: 
// Module Name: interrupt_generator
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


module interrupt_generator(
input sys_clk,
input sys_rst_n,
input int_en,
input int_clr,
input sig_in,
output reg int_out
    );

reg sig_in_d1;
reg sig_in_d2;
wire sig_pos_edge;

// Positive Edge Detector
// Only Process events if int_en = 1
always @(posedge sys_clk) begin
    if(!sys_rst_n) begin
        sig_in_d1 <= 1'b0;
        sig_in_d2 <= 1'b0;
    end else begin
        if(int_en) begin
            sig_in_d1 <= sig_in;
            sig_in_d2 <= sig_in_d1;
        end else begin
            sig_in_d1 <= 1'b0;
            sig_in_d2 <= 1'b0;
        end    
    end
end

assign sig_pos_edge = sig_in_d1 & ~sig_in_d2;

// Generate Level-Triggered Interrupt
// Only process events if int_en = 1
always @(posedge sys_clk) begin
    if(!sys_rst_n) begin
        int_out <= 1'b0;
    end else begin
        if(int_en)begin
            if(int_clr) begin
                int_out <= 1'b0;
            end else if(sig_pos_edge) begin
                int_out <= 1'b1;
            end else begin
                int_out <= int_out;  
            end      
        end else begin
            int_out <= 1'b0;
        end    
    end 
end       
endmodule
