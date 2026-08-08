module encoder(
    input [7:0] d,
    output reg [2:0] y
);

always @(*)
begin
    case(d)
        8'b00000001: y = 3'b000;
        8'b00000010: y = 3'b001;
        8'b00000100: y = 3'b010;
        8'b00001000: y = 3'b011;
        8'b00010000: y = 3'b100;
        8'b00100000: y = 3'b101;
        8'b01000000: y = 3'b110;
        8'b10000000: y = 3'b111;
        default: y = 3'b000;
    endcase
end

endmodule`timescale 1ns/1ps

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

endmodule# Simulation Output

```text
Time    Input       Output

0       00000001    000
10      00000010    001
20      00000100    010
30      00001000    011
40      00010000    100
50      00100000    101
60      01000000    110
70      10000000    111
```

## Expected Waveform

```
Input D0 -> Output 000
Input D1 -> Output 001
Input D2 -> Output 010
Input D3 -> Output 011
Input D4 -> Output 100
Input D5 -> Output 101
Input D6 -> Output 110
Input D7 -> Output 111
```
```Time →

Input
00000001
00000010
00000100
00001000
00010000
00100000
01000000
10000000

Output
000
001
010
011
100
101
110
111