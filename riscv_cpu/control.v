module control(input [6:0] opcode, output reg reg_write, mem_write, b_sel, wb_sel, branch, jal, jalr, output reg [2:0] imm_sel, output reg [1:0] alu_sel, wd_sel);


    always @(*) begin
        reg_write = 1'b0;
        mem_write = 1'b0;
        b_sel     = 1'b0;
        wb_sel    = 1'b0;
        branch    = 1'b0;
        jal       = 1'b0;
        jalr      = 1'b0;
        imm_sel   = 3'd0;
        alu_sel   = 2'd0;
        wd_sel    = 2'd0;
        case(opcode)
            7'b0110011: begin   
                reg_write = 1'b1;
            end
            7'b0010011: begin  
                reg_write = 1'b1;
                b_sel     = 1'b1;
            end
            7'b0000011: begin  
                reg_write = 1'b1;
                b_sel     = 1'b1;
                wb_sel    = 1'b1;
                alu_sel   = 2'd1;
            end
            7'b0100011: begin  
                mem_write = 1'b1;
                b_sel     = 1'b1;
                imm_sel   = 3'd1;
                alu_sel   = 2'd1;
            end
            7'b1100011: begin   
                branch    = 1'b1;
                imm_sel   = 3'd2;
                alu_sel   = 2'd2;
            end
            7'b1101111: begin   
                reg_write = 1'b1;
                jal       = 1'b1;
                imm_sel   = 3'd4;
                wd_sel    = 2'd1;
            end
            7'b1100111: begin   
                reg_write = 1'b1;
                jalr      = 1'b1;
                b_sel     = 1'b1;
                alu_sel   = 2'd1;
                wd_sel    = 2'd1;
            end
            7'b0110111: begin   
                reg_write = 1'b1;
                imm_sel   = 3'd3;
                wd_sel    = 2'd2;
            end
            7'b0010111: begin   
                reg_write = 1'b1;
                imm_sel   = 3'd3;
                wd_sel    = 2'd3;
            end
            default: ;
        endcase
    end




endmodule;