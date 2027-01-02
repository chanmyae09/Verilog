module store_unit(input [31:0] rd2, input [1:0] alu_addr, input [2:0] funct3, input mem_write, output [31:0] wd2 , output [3:0] we2);
    wire [31:0] bt, hw;

    assign bt = {4{rd2[7:0]}};
    assign hw = {2{rd2[15:0]}};

    assign wd2 = funct3[1] ? rd2 : (funct3[0]?  hw : bt);
    wire [3:0] eph, epb;

    assign eph = alu_addr[1] ? 4'b1100: 4'b0011;

    assign epb = alu_addr[1] ? (alu_addr[0] ? 4'b1000: 4'b0100) : (alu_addr[0]? 4'b0010 : 4'b0001);
    assign we2 =  {4{mem_write} } & (funct3[1] ? 4'b1111 : (funct3[0] ? eph : epb));
    
endmodule