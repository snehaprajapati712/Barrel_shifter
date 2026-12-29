`timescale 1ns/1ps
`include "8bit_barrel_shifter.v"

module tb_barrel_shifter;

    reg  [7:0] in;
    reg  [2:0] shift;
    reg        mode;
    wire [7:0] out;
    integer    i;

    barrel_shifter dut (.in(in), .shift(shift), .mode(mode), .out(out));

    initial begin
        $dumpfile("8bit_barrel_shifter.vcd");
        $dumpvars(0, tb_barrel_shifter);

        $monitor("Time=%0t Input=%b Shift=%d Mode=%b Output=%b",
                 $time, in, shift, mode, out);

        in = 8'b00000001;

        // all 16 combinations of mode and shift
        for (i = 0; i < 16; i = i + 1) begin
            {mode, shift} = i;
            #10;    
        end

        $finish;
    end

endmodule