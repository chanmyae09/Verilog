module tb_cpu_top;

    reg clk = 0;
    reg reset = 1;

    cpu_top cpu(.clk(clk), .reset(reset));

    always #5 clk= ~clk;
    integer cycles = 0;

    always @(negedge clk)
        $display("pc=%0d instr=%h", cpu.pc_out, cpu.instr);


    initial begin
        #12 reset = 0;
        while (cpu.instr !== 32'h00000073 && cycles < 1000) begin
                @(negedge clk);          // wait one clock
                cycles = cycles + 1;     // count it
        end

        if (cycles == 1000)
            $display("FAIL: never reached ecall");
        else
            $display("reached ecall after %0d clocks, pc=%0d", cycles, cpu.pc_out);
        $finish;
    

    //     #200;
    //     $display("x1=%0d x2=%0d x3=%0d x4=%0d x5=%0d x6=%0d pc=%0d",
    //             cpu.regfile1.regs[1], cpu.regfile1.regs[2], cpu.regfile1.regs[3],
    //             cpu.regfile1.regs[4], cpu.regfile1.regs[5], cpu.regfile1.regs[6],
    //             cpu.pc_out);
    //     $finish;
    end
endmodule