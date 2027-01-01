module tb_imem;

    reg  [31:0] addr;
    wire [31:0] out;

    integer errors = 0;

    imem t1(addr, out);

    task check(input [31:0] a, input [31:0] expected);
        begin
            addr = a;
            #10;
            if (out !== expected) begin
                $display("FAIL: addr=%0d got=%h expected=%h", a, out, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        check(32'd0, 32'h00500093);   // first instruction
        check(32'd4, 32'h00300113);   // second
        check(32'd8, 32'h002081b3);   // third

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule