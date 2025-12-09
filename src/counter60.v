module counter60 (
    input clk, 
    input rst,
    input stop,
    output reg [3:0] ten,
    output reg [3:0] one,
);

reg [5:0] seconds;

wire one_sec_pulse;

one_second_divider div (
    .clk(clk),
    .rst(rst),
    .one_sec_pulse(one_sec_pulse)
);

always @(posedge one_sec_pulse or posedge rst) begin
    if (rst) begin
        seconds <= 6'd0;
    end else if (~stop) begin
        if (seconds == 6'd59) begin
            seconds <= 6'd0;
        end else begin
            seconds <= seconds + 6'd1;
        end
    end
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        one <= 4'd0;
        ten <= 4'd0;
    end else begin
        one <= seconds % 10;
        ten <= seconds / 10;
    end
end

endmodule
