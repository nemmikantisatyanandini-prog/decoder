`timescale 1ns/1ps

module encoder_tb;

reg [7:0] d;
wire [2:0] y;

encoder uut(
.d(d),
.y(y)
);

initial
begin

$display("Time\tInput\t\tOutput");
$monitor("%0t\t%b\t%b",$time,d,y);

d=8'b00000001;
#10;

d=8'b00000010;
#10;

d=8'b00000100;
#10;

d=8'b00001000;
#10;

d=8'b00010000;
#10;

d=8'b00100000;
#10;

d=8'b01000000;
#10;

d=8'b10000000;
#10;

$finish;

end

endmodule