`timescale 1 ns/1 ps

module verilog_led_blink_tb;

    reg clk = 0;
    wire led;

    verilog_led_blink UUT (.clk(clk), .led(led));

    initial begin
        $dumpfile("verilog_led_blink_tb.vcd");
        $dumpvars(0, verilog_led_blink_tb);

        forever #41.666 clk = !clk;
    end

    initial begin
        #1000000000;
        $finish;
    end

endmodule
