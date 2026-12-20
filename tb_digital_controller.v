`timescale 1ns / 1ps

module tb_digital_controller;

    reg a, b, en, rst;
    wire y;
    integer i;

    // Instantiate the design module
    digital_controller uut (
        .a(a),
        .b(b),
        .en(en),
        .rst(rst),
        .y(y)
    );

    initial begin
        // Create waveform file for GTKWave
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_digital_controller);

        $display("Time | rst en a b | y");
        $display("----------------------");

        // Loop through all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin
            {rst, en, a, b} = i[3:0];
            #10;
            $display("%4t |  %b   %b %b %b | %b", $time, rst, en, a, b, y);
        end

        $finish;
    end

endmodule
