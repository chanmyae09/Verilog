module tb_alu_control;

    reg [1:0] select_alu;
    reg [2:0] f3;
    reg  i30,i5;

    wire [3:0] opt;

    integer errors = 0;
    alu_control t1(select_alu, f3, i30, i5, opt);


    
    task check(input[1:0] alu_sel, input [2:0] funct3, input  inst30, inst5, input [3:0] expected);
    begin
        select_alu = alu_sel;
        f3 =funct3;
        i30 = inst30 ;
        i5 = inst5 ;
        #10
        if(opt!== expected)begin
             $display("FAIL: alu_sel=%b funct3=%b inst30=%b inst5=%b got=%b expected=%b",
                     alu_sel, funct3, inst30, inst5, opt, expected);
            errors = errors + 1;
        end
    end
    endtask

    initial begin
        //    alu_sel funct3 inst30 inst5 expected
        // reg math (inst5 = 1): inst30 counts
        check(2'd0, 3'b000, 1'b0, 1'b1, 4'b0000);   // add
        check(2'd0, 3'b000, 1'b1, 1'b1, 4'b1000);   // sub
        check(2'd0, 3'b101, 1'b0, 1'b1, 4'b0101);   // srl
        check(2'd0, 3'b101, 1'b1, 1'b1, 4'b1101);   // sra
        check(2'd0, 3'b111, 1'b0, 1'b1, 4'b0111);   // and

        // immediate math (inst5 = 0): inst30 only counts for right shifts
        check(2'd0, 3'b000, 1'b0, 1'b0, 4'b0000);   // addi, 5
        check(2'd0, 3'b000, 1'b1, 1'b0, 4'b0000);   // addi, -1: must still add
        check(2'd0, 3'b100, 1'b1, 1'b0, 4'b0100);   // xori, -1: must still xor
        check(2'd0, 3'b101, 1'b0, 1'b0, 4'b0101);   // srli
        check(2'd0, 3'b101, 1'b1, 1'b0, 4'b1101);   // srai

        // load and store: always add
        check(2'd1, 3'b010, 1'b1, 1'b0, 4'b0000);   // lw
        check(2'd1, 3'b010, 1'b1, 1'b1, 4'b0000);   // sw

        // branches: compare
        check(2'd2, 3'b000, 1'b0, 1'b1, 4'b1000);   // beq:  SUB
        check(2'd2, 3'b001, 1'b0, 1'b1, 4'b1000);   // bne:  SUB
        check(2'd2, 3'b100, 1'b0, 1'b1, 4'b0010);   // blt:  SLT
        check(2'd2, 3'b101, 1'b1, 1'b1, 4'b0010);   // bge:  SLT
        check(2'd2, 3'b110, 1'b0, 1'b1, 4'b0011);   // bltu: SLTU
        check(2'd2, 3'b111, 1'b1, 1'b1, 4'b0011);   // bgeu: SLTU

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule