`timescale 1ns/1ps

module priority_encoder_tb;

reg [7:0] d;
wire [2:0] y;

priority_encoder uut (
    .d(d),
    .y(y)
);

initial begin

$display("Time\tInput\t\tOutput");
$monitor("%0t\t%b\t%b", $time, d, y);

// Single active inputs
d = 8'b00000001; #10;
d = 8'b00000010; #10;
d = 8'b00000100; #10;

// Multiple active inputs
d = 8'b00011000; #10; // D4 has priority
d = 8'b00110000; #10; // D5 has priority
d = 8'b11000000; #10; // D7 has priority
d = 8'b11111111; #10; // D7 has priority

// No active input
d = 8'b00000000; #10;

$finish;

end

endmodule