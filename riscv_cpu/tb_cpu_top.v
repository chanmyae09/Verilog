module tb_cpu_top;

    reg clk = 0;
    reg reset = 1;

    cpu_top cpu(.clk(clk), .reset(reset));

    always #5 clk= ~clk;

    always @(negedge clk)
        $display("pc=%0d instr=%h", cpu.pc_out, cpu.instr);

        initial begin
            #12 reset = 0;
            #30;
            $display("x1=%0d x2=%0d x3=%0d",
                    cpu.regfile1.regs[1], cpu.regfile1.regs[2], cpu.regfile1.regs[3]);
            $finish;
        end
endmodule