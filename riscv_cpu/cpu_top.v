module cpu_top(input clk, input reset);


    wire [31:0] next_pc, pc_out, instr;
  
    pc pc1(
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc_out(pc_out)
    );

    imem imem1(
        .addr(pc_out),
        .out(instr)
    );

    wire [3:0] we2;
    wire reg_write, mem_write, b_sel, wb_sel, branch, jal, jalr;
    wire[2:0] imm_sel;
    wire[1:0] alu_sel, wd_sel;
    wire [31:0] imm, rd1, rd2, wd;

    control control1(
        .opcode(instr[6:0]),
        .reg_write(reg_write),
        .mem_write(mem_write),
        .b_sel(b_sel),
        .wb_sel(wb_sel),
        .branch(branch),
        .jal(jal),
        .jalr(jalr),
        .imm_sel(imm_sel),
        .alu_sel(alu_sel),
        .wd_sel(wd_sel)
    );
    imm_gen imm_gen1(.instr(instr), 
    .imm_sel(imm_sel), 
    .imm(imm)
    );

    regfile regfile1(
        .rs1(instr[19:15]),
        .rs2(instr[24:20]),
        .rd(instr[11:7]),
        .wd(wd),
        .reg_write(reg_write),
        .clk(clk),
        .rd1(rd1),
        .rd2(rd2)
    );

    wire [3:0] alu_op;
    wire [31:0] alu_b, result;
    wire zero;


    assign alu_b = b_sel ? imm: rd2;

    alu_control alu_control1(.alu_sel(alu_sel), .funct3(instr[14:12]), .inst30(instr[30]), .inst5(instr[5]), .alu_op(alu_op));
    alu alu1(.a(rd1), .b(alu_b), .alu_op(alu_op), .result(result), .zero(zero));
    wire take; 
    branch_unit branch_unit1(.funct3(instr[14:12]), .zero(zero),
                             .lt(result[0]), .branch(branch),
                             .jal(jal), .jalr(jalr), .take(take));

    wire [31:0] target;
    assign target = jalr? {result[31:1], 1'b0}: pc_out+imm;
    assign next_pc = take ? target : pc_out + 4;
    wire [31:0] write_reg;
    wire [31:0] data_out;
    wire [31:0]ld_out;
    assign write_reg =  wb_sel ? ld_out : result;
    assign wd = wd_sel[0] ? (wd_sel[1] ? pc_out + imm : pc_out+4 ) : (wd_sel[1] ?  imm : write_reg);


    wire [31:0] wd2;
    dmem dmem1(.addr(result), .mem_write(we2), .to_write(wd2), .clk(clk), .data_out(data_out));

    load_unit lu1(.mem_out(data_out), .alu_addr(result[1:0]), .funct3(instr[14:12]), .ld_out(ld_out));


    store_unit su1(.rd2(rd2), .alu_addr(result[1:0]), .funct3(instr[14:12]), .mem_write(mem_write), .wd2(wd2), .we2(we2));


endmodule