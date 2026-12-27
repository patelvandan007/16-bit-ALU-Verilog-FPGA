module alu_16bit (
    input [15:0] A,
    input [15:0] B,
    input [3:0] sel,

    output reg [31:0] out,

    output reg Carry,
    output reg Zero,
    output reg Sign,
    output reg Overflow,
    output reg Parity,
    output reg AuxCarry,
    output reg DivByZero
);

reg [16:0] sum;

always @(*) begin

    out       = 32'd0;
    Carry     = 1'b0;
    Zero      = 1'b0;
    Sign      = 1'b0;
    Overflow  = 1'b0;
    Parity    = 1'b0;
    AuxCarry  = 1'b0;
    DivByZero = 1'b0;
    sum       = 17'd0;

    case (sel)

        // Addition
        4'b0000: begin
            sum = A + B;
            out = {16'd0, sum[15:0]};
            Carry = sum[16];
            Overflow = (A[15] == B[15]) &&
                       (out[15] != A[15]);
            AuxCarry = ((A[3:0] + B[3:0]) > 4'hF);
        end

        // Subtraction
        4'b0001: begin
            sum = A - B;
            out = {16'd0, sum[15:0]};
            Carry = sum[16];
            Overflow = (A[15] != B[15]) &&
                       (out[15] != A[15]);
            AuxCarry = ((A[3:0] - B[3:0]) < 0);
        end

        // Increment
        4'b0010: begin
            sum = A + 1;
            out = {16'd0, sum[15:0]};
            Carry = sum[16];
            Overflow = (A[15] == 0 && out[15] == 1);
            AuxCarry = ((A[3:0] + 1) > 4'hF);
        end

        // Decrement
        4'b0011: begin
            sum = A - 1;
            out = {16'd0, sum[15:0]};
            Carry = sum[16];
            Overflow = (A[15] == 1 && out[15] == 0);
            AuxCarry = ((A[3:0] - 1) < 0);
        end

        // AND
        4'b0100:
            out = {16'd0, (A & B)};

        // OR
        4'b0101:
            out = {16'd0, (A | B)};

        // XOR
        4'b0110:
            out = {16'd0, (A ^ B)};

        // NOT
        4'b0111:
            out = {16'd0, (~A)};

        // Rotate Left
        4'b1000:
            out = {16'd0, {A[14:0], A[15]}};

        // Rotate Right
        4'b1001:
            out = {16'd0, {A[0], A[15:1]}};

        // Arithmetic Right Shift
        4'b1010:
            out = {16'd0, ($signed(A) >>> 1)};

        // Logical Left Shift
        4'b1011:
            out = {16'd0, (A << 1)};

        // Transfer A
        4'b1100:
            out = {16'd0, A};

        // Comparison
        4'b1101: begin
            if (A == B)
                out = 32'd0;
            else if (A > B)
                out = 32'd1;
            else
                out = 32'd2;
        end

        // Multiplication
        4'b1110:
            out = A * B;

        // Division
        4'b1111: begin
            if (B != 0)
                out = A / B;
            else begin
                out = 32'hFFFFFFFF;
                DivByZero = 1'b1;
            end
        end

        default:
            out = 32'd0;

    endcase

    // Common flag calculations
    Zero   = (out[15:0] == 16'd0);
    Sign   = out[15];
    Parity = ~(^out[7:0]);

end

endmodule
