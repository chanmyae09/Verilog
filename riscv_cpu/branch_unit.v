module branch_unit (input [2:0]funct3, input wire zero, lt, branch, jal, jalr, output reg take); 

    reg cond;
    always @(*)begin
        case(funct3)
            3'b000: cond = zero ? 1: 0;
            3'b001: cond = zero ? 0: 1;
            3'b100: cond = lt ? 1: 0;
            3'b101: cond = lt ? 0: 1;
            3'b110: cond = lt ? 1: 0;
            3'b111: cond = lt ? 0: 1;
            default: cond = 0;
        endcase
        take = (branch & cond) | jal | jalr;
    end

endmodule