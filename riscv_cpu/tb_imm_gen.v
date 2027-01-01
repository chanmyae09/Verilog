module imm_gen_tb;


    reg[31:0] instr;
    reg [2:0] imm_sel;
    wire[31:0] imm;


    imm_gen t1(instr, imm_sel, imm);
    integer errors = 0;

    task check(input [31:0] instr_t, input [2:0] imm_sel_t , input  [31:0] expected );
        begin
            instr = instr_t;
            imm_sel = imm_sel_t;
            #10;
            if (imm !== expected) begin
                $display("FAIL: instr=%h imm_sel=%0d imm=%0d expected=%0d",
                         instr_t, imm_sel_t, $signed(imm), $signed(expected));
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        // I type
        check(32'h00510093, 0, 5);              // addi x1, x2, 5
        check(32'hffb10093, 0, -5);             // addi x1, x2, -5
        // S type
        check(32'h00112423, 1, 8);              // sw x1, 8(x2)
        check(32'hfe112c23, 1, -8);             // sw x1, -8(x2)
        // B type
        check(32'h00208863, 2, 16);             // beq x1, x2, 16
        check(32'hfe208ce3, 2, -8);             // beq x1, x2, -8
        check(32'h002080e3, 2, 2048);           // beq x1, x2, 2048
        // U type
        check(32'h123452b7, 3, 32'h12345000);   // lui x5, 0x12345
        // J type
        check(32'h001000ef, 4, 2048);           // jal x1, 2048
        check(32'hffdff0ef, 4, -4);             // jal x1, -4

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule