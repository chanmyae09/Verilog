module tb_regfile;

    // signals we control
    reg  [4:0]  rs1, rs2, rd;
    reg  [31:0] wd;
    reg         reg_write, clk;

    // signals that come out of the register file
    wire [31:0] rd1, rd2;

    integer errors = 0;
    integer i;

    regfile t1(rs1, rs2, rd, wd, reg_write, clk, rd1, rd2);

    initial clk = 0;
    always #5 clk = ~clk;

    // Put a value on the write port and wait for one clock edge.
    // we = 1 is a real write, we = 0 should change nothing.
    task write(input we, input [4:0] r, input [31:0] value);
        begin
            reg_write = we;
            rd = r;
            wd = value;
            @(posedge clk); #1;
            reg_write = 0;
        end
    endtask

    // Read two registers at once and compare both. No clock needed.
    task check(input [4:0] r1, input [31:0] expected1,
               input [4:0] r2, input [31:0] expected2);
        begin
            rs1 = r1;
            rs2 = r2;
            #1;
            if (rd1 !== expected1 || rd2 !== expected2) begin
                $display("FAIL: x%0d=%0d (expected %0d), x%0d=%0d (expected %0d)",
                         r1, rd1, expected1, r2, rd2, expected2);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        // 1. A written value can be read back, on both read ports
        write(1, 5, 100);
        check(5, 100, 5, 100);

        // 2. x0 is always 0, even after a write to it
        write(1, 0, 77);
        check(0, 0, 0, 0);

        // 3. Nothing changes when reg_write is 0
        write(0, 5, 55);
        check(5, 100, 5, 100);

        // 4. Two different registers can be read at once
        write(1, 6, 200);
        check(5, 100, 6, 200);

        // 5. The write waits for the clock edge
        reg_write = 1;
        rd = 5;
        wd = 300;
        check(5, 100, 6, 200);      // no edge yet, so still the old value
        @(posedge clk); #1;
        reg_write = 0;
        check(5, 300, 6, 200);      // after the edge, the new value

        // 6. All registers are separate: fill x1 to x31, then read them all
        for (i = 1; i < 32; i = i + 1)
            write(1, i, i * 10);
        for (i = 1; i < 32; i = i + 1)
            check(i, i * 10, 0, 0);

        if (errors == 0)
            $display("PASS: all tests");
        else
            $display("%0d checks FAILED", errors);
        $finish;
    end

endmodule