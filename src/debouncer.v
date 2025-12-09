
module debouncer #(parameter N = 1000) (input clk, input sin, output reg sout);
    localparam IDLE = 1'b0;
    localparam DEBOUNCE = 1'b1;

    reg state = IDLE;
    reg [$clog2(N)-1:0] counter = 0;
    reg sin_sync = 0;

    always @(posedge clk) begin
        sin_sync <= sin;

        case (state)
            IDLE: begin
                if (sin_sync != sout) begin
                    state <= DEBOUNCE;
                    counter <= 0;
                end
            end
            DEBOUNCE: begin
                if (sin_sync == sout)
                    state <= IDLE;
                else if (counter == N-1) begin
                    sout <= sin_sync;
                    state <= IDLE;
                end else
                    counter <= counter + 1'b1;
            end
        endcase
    end
endmodule