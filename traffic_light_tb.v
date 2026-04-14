`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg reset;
wire [2:0] light;

// Instantiate DUT
traffic_light uut (
    .clk(clk),
    .reset(reset),
    .light(light)
);

// Clock generation (10ns period)
always #5 clk = ~clk;

// Dump for GTKWave
initial begin
    $dumpfile("traffic.vcd");
    $dumpvars(0, traffic_light_tb);
end

// Test sequence
initial begin
    clk = 0;
    reset = 1;

    #10 reset = 0;

    #100 $finish;
end

endmodule