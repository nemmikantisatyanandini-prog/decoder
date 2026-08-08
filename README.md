
# decoder
my 7th verilog
`timescale 1ns/1ps

module decoder_2to4_tb;

reg [1:0] A;
wire [3:0] Y;

// Instantiate the decoder
decoder_2to4 uut (
    .A(A),
    .Y(Y)
);

initial begin

    $display("A1 A0 | Y3 Y2 Y1 Y0");
    $display("---------------------");

    A = 2'b00;
    #10;
    $display("%b  |  %b", A, Y);

    A = 2'b01;
    #10;
    $display("%b  |  %b", A, Y);

    A = 2'b10;
    #10;
    $display("%b  |  %b", A, Y);

    A = 2'b11;
    #10;
    $display("%b  |  %b", A, Y);

    $finish;
end

endmodule
A1 A0 | Y3 Y2 Y1 Y0
---------------------
00  |  0001
01  |  0010
10  |  0100
11  |  1000
# 2-to-4 Decoder using Verilog

## Description

This project implements a 2-to-4 Decoder using Verilog HDL.

A 2-to-4 Decoder takes a 2-bit input and activates
one of four output lines.

## Truth Table

| A1 | A0 | Y3 | Y2 | Y1 | Y0 |
|----|----|----|----|----|----|
| 0  | 0  | 0  | 0  | 0  | 1  |
| 0  | 1  | 0  | 0  | 1  | 0  |
| 1  | 0  | 0  | 1  | 0  | 0  |
| 1  | 1  | 1  | 0  | 0  | 0  |

## Files

- `decoder_2to4.v` - Decoder module
- `decoder_2to4_tb.v` - Testbench
- `README.md` - Project documentation

## Running in VS Code

Open the project folder in VS Code.

Compile using Icarus Verilog:

```bash
iverilog -o decoder decoder_2to4.v decoder_2to4_tb.v
```

Run the simulation:

```bash
vvp decoder
```

## Author

N. Satya Nandini
//=========================================================
// 2-to-4 Decoder
// Description: Converts 2-bit input into 4 output lines
//=========================================================

module decoder_2to4 (
    input  [1:0] A,
    output reg [3:0] Y
);

always @(*) begin
    case (A)
        2'b00: Y = 4'b0001;
        2'b01: Y = 4'b0010;
        2'b10: Y = 4'b0100;
        2'b11: Y = 4'b1000;
        default: Y = 4'b0000;
    endcase
end

endmodule
