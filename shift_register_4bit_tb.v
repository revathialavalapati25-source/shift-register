`timescale 1ns/1ps

module shift_register_4bit_tb;

    reg clk;
    reg reset;
    reg serial_in;
    wire [3:0] q;

    shift_register_4bit uut (
        .clk(clk),
        .reset(reset),
        .serial_in(serial_in),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Reset=%b | Serial_In=%b | Q=%b",
                 $time, reset, serial_in, q);

        clk = 0;
        reset = 1;
        serial_in = 0;

        #10 reset = 0;

        serial_in = 1; #10;
        serial_in = 0; #10;
        serial_in = 1; #10;
        serial_in = 1; #10;

        serial_in = 0; #10;

        reset = 1; #10;

        $finish;
    end

endmodule