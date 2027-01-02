module dmem(input [31:0] addr, input mem_write, input [31:0] to_write, input clk, output [31:0] data_out);


    reg [31:0] regs[1023:0];

    assign data_out = regs[addr>>2];

    always @(posedge clk)begin
        if(mem_write)
            regs[addr>>2]<=to_write;
    end
endmodule