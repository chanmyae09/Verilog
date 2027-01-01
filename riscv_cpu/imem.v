module imem(input [31:0] addr, output [31:0] out);

    reg [31:0] regs[1023:0];
    initial $readmemh("program.hex", regs);
    assign out = regs[addr>>2];
endmodule