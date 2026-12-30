module tb_control;


    reg [6:0] opcode;
    wire    reg_write, mem_write, b_sel, wb_sel, branch, jal, jalr;
    wire [2:0] imm_sel;
    wire [1:0] alu_sel, wd_sel;

    integer errors = 0;

    control t1(opcode, reg_write, mem_write, b_sel, wb_sel, branch, jal, jalr, imm_sel, alu_sel, wd_sel);


    wire [13:0] got = {reg_write, mem_write, b_sel, wb_sel, branch, jal, jalr,
                       imm_sel, alu_sel, wd_sel};
    task check(input [6:0] op, input[13:0] expected);
    begin
        opcode = op;
        #10
        if(got !== expected)begin
            $display("FAIL: opcode=%b got=%b expected=%b", op, got, expected);
            errors = errors +1;
        end
    end
    endtask

    initial begin
        check(7'b0110011, 14'b1_0_0_0_0_0_0_000_00_00);   // reg math
        check(7'b0010011, 14'b1_0_1_0_0_0_0_000_00_00);   // imm math
        check(7'b0000011, 14'b1_0_1_1_0_0_0_000_01_00);   // load
        check(7'b0100011, 14'b0_1_1_0_0_0_0_001_01_00);   // store
        check(7'b1100011, 14'b0_0_0_0_1_0_0_010_10_00);   // branch
        check(7'b1101111, 14'b1_0_0_0_0_1_0_100_00_01);   // jal
        check(7'b1100111, 14'b1_0_1_0_0_0_1_000_01_01);   // jalr
        check(7'b0110111, 14'b1_0_0_0_0_0_0_011_00_10);   // lui
        check(7'b0010111, 14'b1_0_0_0_0_0_0_011_00_11);   // auipc
        check(7'b1110011, 14'b0_0_0_0_0_0_0_000_00_00);   // ecall: does nothing

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule

