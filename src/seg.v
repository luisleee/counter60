module seg(input [3:0] x, output reg [6:0] s);
    always @(*) begin
        case (x)
            0: s = 7'b100_0000;
            1: s = 7'b111_1001;
            2: s = 7'b010_0100;
            3: s = 7'b011_0000;
            4: s = 7'b001_1001;
            5: s = 7'b001_0010;
            6: s = 7'b000_0010;
            7: s = 7'b111_1000;
            8: s = 7'b000_0000;
            9: s = 7'b001_0000;
            default: s = 7'b111_1111;
        endcase
    end
endmodule

module seg2(input [3:0] x1, input [3:0] x2, input clk, output reg [6:0] SEG, output reg SEL);
    reg [6:0] SEGL;
    reg [6:0] SEGR;

    reg [12:0] count;

    seg sl(
        .x(x1),
        .s(SEGL)
    );

    seg sr(
        .x(x2),
        .s(SEGR)
    );

    always @(posedge clk) begin
        count <= count + 1;
    end

    always @(posedge count[12]) begin
        SEL <= ~SEL;
        if (SEL) begin
            SEG <= SEGL;
        end else begin
            SEG <= SEGR;
        end
    end
endmodule