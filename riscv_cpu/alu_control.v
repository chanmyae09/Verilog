module alu_control(input[1:0] alu_sel, input [2:0] funct3, input wire inst30, inst5, output reg [3:0] alu_op);

    reg[3:0] branch_op;

    always @(*)begin
        case(funct3[2:1])
            2'b00: branch_op = 4'b1000;
            2'b10: branch_op = 4'b0010;
            2'b11: branch_op = 4'b0011;
            default: branch_op = 4'b0000;
        endcase



        case(alu_sel)
            2'b0: alu_op = {  ((inst5 || funct3 == 3'b101) ? inst30 : 1'b0) , funct3};
            2'b01: alu_op = 4'b0000;
            2'b10: alu_op = branch_op;
            default: alu_op = 4'b0000;
        endcase
    end

endmodule

            