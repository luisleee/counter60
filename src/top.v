module top(input clk, input RESET, input STOP, output reg [6:0] SEG, output reg SEL);
    
    reg D_RESET, D_STOP;
    reg R_LAST, S_LAST;
    debouncer dr(
        .clk(clk),
        .sin(RESET),
        .sout(D_RESET),
    );
    debouncer ds(
        .clk(clk),
        .sin(STOP),
        .sout(D_STOP),
    );

    reg rst;
    reg stop;

    always @(posedge clk) begin
        R_LAST <= D_RESET;
        S_LAST <= D_STOP;

        rst <= !R_LAST && D_RESET;

        if (!S_LAST && D_STOP) stop <= ~stop;
    end

    reg [3:0] ten;
    reg [3:0] one;
    counter60 c(
        .clk(clk),
        .rst(rst),
        .stop(stop),
        .ten(ten),
        .one(one)
    );

    seg2 s(
        .x1(ten),
        .x2(one),
        .clk(clk),
        .SEG(SEG),
        .SEL(SEL),
    );
endmodule