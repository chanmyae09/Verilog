module sv_counter(input reset, clk, output reg [6:0] seg , output [3:0] an);

    reg [3:0] num;
    reg [26:0] count;
    parameter LAST = 99999999;
    always @(*) begin
        case (num)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;  // all bars off
        endcase
    end

    always @(posedge clk)begin
        if(reset)
            num <=  4'd0;
        else if(count == LAST)
            if(num == 4'd9)
                num <=4'd0;
            else
                num <=  num+1;

    end

    always @(posedge clk)begin
        if(reset)
            count <= 27'b0;
        else if(count == LAST)
            count <= 27'b0;
        else
            count <=count+1; 
    end


    assign an = 4'b1110;

endmodule