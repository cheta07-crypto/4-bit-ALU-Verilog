`timescale 1ns/1ps
module alu(
    input      [3:0] a,
    input      [3:0] b,
    input      [2:0] sel,
    output reg [3:0] out,
    output reg       cout
);
    always @(*) begin
        case(sel)
            3'b000 : {cout, out} = a + b;
            3'b001 : {cout, out} = a + (~b) + 1;
            3'b010 : {cout, out} = {1'b0, a & b};
            3'b011 : {cout, out} = {1'b0, a | b};
            3'b100 : {cout, out} = {1'b0, a ^ b};
            default: {cout, out} = 5'b0;
        endcase
    end
endmodule