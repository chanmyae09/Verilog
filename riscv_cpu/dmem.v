module dmem(input [31:0] addr, input [3:0] mem_write, input [31:0] to_write, input clk, output [31:0] data_out);


    reg [31:0] regs[1023:0];

    assign data_out = regs[addr>>2];

    always @(posedge clk)begin
        if(mem_write[0])
            regs[addr>>2][7:0]<=to_write[7:0];
        if(mem_write[1])
            regs[addr>>2][15:8]<=to_write[15:8];
        if(mem_write[2])
            regs[addr>>2][23:16]<=to_write[23:16];
        if(mem_write[3])
            regs[addr>>2][31:24]<=to_write[31:24];
    end
endmodule