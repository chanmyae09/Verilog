module tb_alu;

    reg  [31:0] a, b;
    reg  [3:0]  alu_op;
    wire [31:0] out;
    wire        zero;

    integer errors = 0;

    alu t1(a, b, alu_op, out, zero);

    // Set the inputs, wait, then compare out and zero with what we expect
    task check(input [3:0] op, input [31:0] in_a, in_b, expected);
        begin
            alu_op = op;
            a = in_a;
            b = in_b;
            #10;
            if (out !== expected || zero !== (expected == 0)) begin
                $display("FAIL: op=%b a=%h b=%h out=%h expected=%h zero=%b",
                         op, a, b, out, expected, zero);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        // ADD
        check(4'b0000, 5, 3, 8);
        check(4'b0000, 32'hFFFFFFFF, 1, 0);           // wraps around to 0
        // SUB
        check(4'b1000, 5, 3, 2);
        check(4'b1000, 7, 7, 0);                      // equal, so zero = 1
        check(4'b1000, 3, 5, -2);
        // SLL
        check(4'b0001, 1, 0, 1);                      // shift by 0
        check(4'b0001, 1, 31, 32'h80000000);          // biggest shift
        check(4'b0001, 1, 33, 2);                     // only the low 5 bits count
        // SLT, signed
        check(4'b0010, -1, 1, 1);                     // -1 < 1
        check(4'b0010, 1, -1, 0);
        check(4'b0010, 4, 4, 0);
        // SLTU, unsigned
        check(4'b0011, -1, 1, 0);                     // -1 is the biggest number here
        check(4'b0011, 1, -1, 1);
        // XOR, OR, AND
        check(4'b0100, 4'b1100, 4'b1010, 4'b0110);
        check(4'b0110, 4'b1100, 4'b1010, 4'b1110);
        check(4'b0111, 4'b1100, 4'b1010, 4'b1000);
        // SRL, fills with 0
        check(4'b0101, 32'h80000000, 31, 1);
        check(4'b0101, -8, 1, 32'h7FFFFFFC);
        check(4'b0101, 8, 33, 4);
        // SRA, fills with the sign bit
        check(4'b1101, -8, 1, -4);
        check(4'b1101, 8, 1, 4);
        check(4'b1101, 32'h80000000, 31, -1);
        check(4'b1101, -8, 33, -4);
        // a code that isn't used goes to default
        check(4'b1111, 5, 3, 0);

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule