// alu.v - 32-bit Arithmetic Logic Unit for RV32I
module alu (
    input  wire [31:0] a,        // first operand (rs1)
    input  wire [31:0] b,        // second operand (rs2 or immediate)
    input  wire [3:0]  op,       // operation select
    output reg  [31:0] result    // output
);

    // Operation codes
    localparam [3:0] ALU_ADD  = 4'd0,
                     ALU_SUB  = 4'd1,
                     ALU_SLL  = 4'd2,
                     ALU_SLT  = 4'd3,
                     ALU_SLTU = 4'd4,
                     ALU_XOR  = 4'd5,
                     ALU_SRL  = 4'd6,
                     ALU_SRA  = 4'd7,
                     ALU_OR   = 4'd8,
                     ALU_AND  = 4'd9;

    // Only the low 5 bits of b are used as a shift amount
    wire [4:0] shamt = b[4:0];

    always @* begin
        case (op)
            ALU_ADD:  result = a + b;
            ALU_SUB:  result = a - b;
            ALU_SLL:  result = a << shamt;
            ALU_SLT:  result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            ALU_SLTU: result = (a < b) ? 32'd1 : 32'd0;
            ALU_XOR:  result = a ^ b;
            ALU_SRL:  result = a >> shamt;
            ALU_SRA:  result = $signed(a) >>> shamt;
            ALU_OR:   result = a | b;
            ALU_AND:  result = a & b;
            default:  result = 32'd0;
        endcase
    end

endmodule
