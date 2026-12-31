module tb_branch_unit;

    reg  [2:0] funct3;
    reg        zero, lt, branch, jal, jalr;
    wire       take;

    integer errors = 0;

    branch_unit t1(funct3, zero, lt, branch, jal, jalr, take);

    task check(input [2:0] f, input z, l, b, j, jr, input expected);
        begin
            funct3 = f;
            zero   = z;
            lt     = l;
            branch = b;
            jal    = j;
            jalr   = jr;
            #10;
            if (take !== expected) begin
                $display("FAIL: funct3=%b zero=%b lt=%b branch=%b jal=%b jalr=%b got=%b expected=%b",
                         f, z, l, b, j, jr, take, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        //    funct3  zero  lt    branch jal   jalr  expected
        check(3'b000, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b1);   // beq,  equal
        check(3'b000, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);   // beq,  different
        check(3'b001, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);   // bne,  equal
        check(3'b001, 1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 1'b1);   // bne,  different
        check(3'b100, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b1);   // blt,  a < b
        check(3'b100, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);   // blt,  a >= b
        check(3'b101, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);   // bge,  a < b
        check(3'b101, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b1);   // bge,  a >= b
        check(3'b110, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b1);   // bltu, a < b
        check(3'b110, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);   // bltu, a >= b
        check(3'b111, 1'b0, 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);   // bgeu, a < b
        check(3'b111, 1'b1, 1'b0, 1'b1, 1'b0, 1'b0, 1'b1);   // bgeu, a >= b

        check(3'b000, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);   // add with result 0: no jump
        check(3'b000, 1'b0, 1'b0, 1'b0, 1'b1, 1'b0, 1'b1);   // jal:  always
        check(3'b000, 1'b0, 1'b0, 1'b0, 1'b0, 1'b1, 1'b1);   // jalr: always

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule