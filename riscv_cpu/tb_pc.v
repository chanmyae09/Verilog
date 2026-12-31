module tb_pc;

    reg  [31:0] next_pc;
    reg         clk = 0;
    reg         reset;
    wire [31:0] pc_out;

    integer errors = 0;

    pc t1(next_pc, clk, reset, pc_out);

    always #5 clk = ~clk;       // rising edges at 5, 15, 25, ...

    task check(input r, input [31:0] n, input [31:0] expected);
        begin
            reset   = r;
            next_pc = n;
            @(posedge clk);     // wait for the edge
            #1;                 // let pc_out settle
            if (pc_out !== expected) begin
                $display("FAIL: reset=%b next_pc=%h got=%h expected=%h", r, n, pc_out, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        check(1'b1, 32'h00000064, 32'h00000000);   // reset wins: goes to 0
        check(1'b0, 32'h00000004, 32'h00000004);   // normal step
        check(1'b0, 32'h00000008, 32'h00000008);   // normal step
        check(1'b0, 32'h00000100, 32'h00000100);   // a jump

        // between edges, a new next_pc must not get through yet
        next_pc = 32'h00000200;
        #2;
        if (pc_out !== 32'h00000100) begin
            $display("FAIL: pc_out changed without a clock edge");
            errors = errors + 1;
        end

        check(1'b1, 32'h00000200, 32'h00000000);   // reset again

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d tests FAILED", errors);
        $finish;
    end

endmodule