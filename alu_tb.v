`timescale 1ns/1ps

module tb_alu_16bit;

reg [15:0] A, B;
reg [3:0] sel;

wire [31:0] out;
wire Carry, Zero, Sign, Overflow;
wire Parity, AuxCarry, DivByZero;

// ALU instantiation
alu_16bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .out(out),
    .Carry(Carry),
    .Zero(Zero),
    .Sign(Sign),
    .Overflow(Overflow),
    .Parity(Parity),
    .AuxCarry(AuxCarry),
    .DivByZero(DivByZero)
);

// Display output whenever an input or output changes
initial begin
    $monitor("Time=%0t | A=%h | B=%h | sel=%b | out=%h | Carry=%b | Zero=%b | Sign=%b | Overflow=%b | Parity=%b | AuxCarry=%b | DivByZero=%b",
             $time, A, B, sel, out, Carry, Zero, Sign,
             Overflow, Parity, AuxCarry, DivByZero);
end

initial begin

    // Addition
    A = 16'd10; B = 16'd5; sel = 4'b0000;
    #10;

    // Subtraction
    A = 16'd10; B = 16'd5; sel = 4'b0001;
    #10;

    // Increment
    A = 16'd10; B = 16'd0; sel = 4'b0010;
    #10;

    // Decrement
    A = 16'd10; B = 16'd0; sel = 4'b0011;
    #10;

    // AND
    A = 16'h00FF; B = 16'h0F0F; sel = 4'b0100;
    #10;

    // OR
    A = 16'h00FF; B = 16'h0F0F; sel = 4'b0101;
    #10;

    // XOR
    A = 16'h00FF; B = 16'h0F0F; sel = 4'b0110;
    #10;

    // NOT
    A = 16'h00FF; B = 16'd0; sel = 4'b0111;
    #10;

    // Rotate Left
    A = 16'h8001; B = 16'd0; sel = 4'b1000;
    #10;

    // Rotate Right
    A = 16'h8001; B = 16'd0; sel = 4'b1001;
    #10;

    // Arithmetic Right Shift
    A = 16'h8000; B = 16'd0; sel = 4'b1010;
    #10;

    // Logical Left Shift
    A = 16'h0003; B = 16'd0; sel = 4'b1011;
    #10;

    // Transfer
    A = 16'h1234; B = 16'd0; sel = 4'b1100;
    #10;

    // Comparison - Equal
    A = 16'd10; B = 16'd10; sel = 4'b1101;
    #10;

    // Comparison - A greater than B
    A = 16'd20; B = 16'd10; sel = 4'b1101;
    #10;

    // Comparison - A less than B
    A = 16'd5; B = 16'd10; sel = 4'b1101;
    #10;

    // Multiplication
    A = 16'd100; B = 16'd20; sel = 4'b1110;
    #10;

    // Division
    A = 16'd100; B = 16'd10; sel = 4'b1111;
    #10;

    // Division by zero
    A = 16'd100; B = 16'd0; sel = 4'b1111;
    #10;

    $finish;

end

endmodule
