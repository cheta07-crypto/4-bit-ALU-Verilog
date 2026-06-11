`timescale 1ns/1ps
module alu_tb();
    reg  [3:0] a_tb, b_tb;
    reg  [2:0] sel_tb;
    wire [3:0] out_tb;
    wire       cout_tb;

    alu dut(
        .a    (a_tb),
        .b    (b_tb),
        .sel  (sel_tb),
        .out  (out_tb),
        .cout (cout_tb)
    );

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);
    end

    initial begin
        // Test set 1: a=1010, b=1111
        a_tb = 4'b1010; b_tb = 4'b1111;
        sel_tb = 3'b000; #10; // ADD  
        sel_tb = 3'b001; #10; // SUB  
        sel_tb = 3'b010; #10; // AND  
        sel_tb = 3'b011; #10; // OR
        sel_tb = 3'b100; #10; // XOR

        // Test set 2: a=0110, b=1101
        a_tb = 4'b0110; b_tb = 4'b1101;
        sel_tb = 3'b000; #10; // ADD
        sel_tb = 3'b001; #10; // SUB
        sel_tb = 3'b010; #10; // AND
        sel_tb = 3'b011; #10; // OR 
        sel_tb = 3'b100; #10; // XOR

        $finish;
    end

    initial begin
        $monitor("Time=%0dns | a=%b b=%b sel=%b | out=%b cout=%b",
                  $time, a_tb, b_tb, sel_tb, out_tb, cout_tb);
    end
endmodule