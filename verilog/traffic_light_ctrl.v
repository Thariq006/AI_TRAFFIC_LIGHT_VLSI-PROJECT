module traffic_light_ctrl (
//  Inputs 
input wire clk, 
input wire rst_n, 
input wire [1:0] ai_code,
//  Outputs 
output reg [2:0] light_N, 
output reg [2:0] light_S, 
output reg [2:0] light_E, 
output reg [2:0] light_W
);
localparam CLEAR = 2'b00; 
localparam LIGHT = 2'b01; 
localparam HEAVY = 2'b10; 
localparam EMERGENCY = 2'b11; 
reg [1:0] state;
reg [1:0] next_state;
always @(posedge clk) begin
if (!rst_n)
state <= CLEAR; 
else
state <= next_state; 
end
always @(*) begin
next_state = ai_code;
end
always @(*) begin
// Safe default: all RED (ERROR STATE)
light_N = 3'b100; // RED
light_S = 3'b100; // RED
light_E = 3'b100; // RED
light_W = 3'b100; // RED

case (state)

// Very low traffic: all directions get GREEN
CLEAR: begin
light_N = 3'b001; // GREEN
light_S = 3'b001; // GREEN
light_E = 3'b001; // GREEN
light_W = 3'b001; // GREEN
end
LIGHT: begin
// Normal traffic: prioritise North-South flow
light_N = 3'b001; // GREEN (North goes)
light_S = 3'b001; // GREEN (South goes)
light_E = 3'b100; // RED (East waits)
light_W = 3'b100; // RED (West waits)
end
HEAVY: begin
// Heavy traffic: N/S green, E/W on yellow (prepare to stop)
light_N = 3'b001; // GREEN
light_S = 3'b001; // GREEN
light_E = 3'b010; // YELLOW (slow down)
light_W = 3'b010; // YELLOW (slow down)
end
EMERGENCY: begin
// Emergency: clear ALL directions immediately
// Ambulance or police override
light_N = 3'b100; // RED
light_S = 3'b100; // RED
light_E = 3'b100; // RED
light_W = 3'b100; // RED
end
default: begin
// Should never reach here in correct operation
// But always provide a safe default
light_N = 3'b100;
light_S = 3'b100;
light_E = 3'b100;
light_W = 3'b100;
end
endcase
end
endmodule // End of traffic_light_ctrl