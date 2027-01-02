module load_unit (input [31:0] mem_out, input[1:0] alu_addr, input [2:0] funct3, output [31:0] ld_out);

    wire [7:0] b1, b2, b3, b4;
    assign b1= mem_out[7:0];
    assign b2= mem_out[15:8];
    assign b3= mem_out[23:16];
    assign b4= mem_out[31:24];

    wire [7:0]b;
    assign b = alu_addr[1] ? (alu_addr[0] ? b4 : b3) : (alu_addr[0] ? b2 : b1);

    wire sgn;
    assign sgn = funct3[2] ? 0 : b[7];

    wire [31:0] bt;
    assign bt = { { 24{sgn}}, b};

    wire [15:0] h1, h2;

    assign h1 = mem_out[15:0];
    assign h2 = mem_out[31:16];

    wire [15:0]h;

    assign h = alu_addr[1] ? h2 : h1;
    wire sgnh;

    assign sgnh = funct3[2] ? 0 : h[15];

    wire [31:0] hw;
    assign hw = { {16{sgnh}}, h};

    assign ld_out = funct3[1] ? mem_out : (funct3[0] ? hw : bt);
endmodule;


