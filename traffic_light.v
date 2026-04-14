module traffic_light(
    input clk,
    input reset,
    output reg [2:0] light   // {Red, Yellow, Green}
);

// State declaration
reg [1:0] state, next_state;

// State encoding
parameter S0 = 2'b00; // Green
parameter S1 = 2'b01; // Yellow
parameter S2 = 2'b10; // Red

// State transition (sequential)
always @(posedge clk or posedge reset) begin
    if (reset)
        state <= S0;
    else
        state <= next_state;
end

// Next state logic (combinational)
always @(*) begin
    case(state)
        S0: next_state = S1;
        S1: next_state = S2;
        S2: next_state = S0;
        default: next_state = S0;
    endcase
end

// Output logic (Moore → depends ONLY on state)
always @(*) begin
    case(state)
        S0: light = 3'b001; // Green ON
        S1: light = 3'b010; // Yellow ON
        S2: light = 3'b100; // Red ON
        default: light = 3'b000;
    endcase
end

endmodule