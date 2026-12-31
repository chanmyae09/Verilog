module pc(input [31:0] next_pc, input clk, reset, output reg [31:0] pc_out);


    always @(posedge clk)begin
        if(reset)
            pc_out <= 0;
        else
            pc_out <=next_pc;

    end
endmodule