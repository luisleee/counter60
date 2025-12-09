module one_second_divider (
    input wire clk,
    input wire rst,
    output reg one_sec_pulse
);

parameter CLK_FREQ = 24'd12_000_000;
reg [23:0] cnt;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        cnt <= 24'd0;
        one_sec_pulse <= 1'b0;
    end else begin
        if (cnt == (CLK_FREQ/2) - 1) begin
            cnt <= 24'd0;
            one_sec_pulse <= ~one_sec_pulse;
        end else begin
            cnt <= cnt + 1'b1;
        end
    end
end

endmodule