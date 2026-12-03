module counter(
    input clk,
    input sh,
    input reset,
    output reg [3:0] q,
    output flag
);

always @(posedge clk) begin
    if (reset) begin
        q <= 4'b0000;
    end else if (sh) begin
        q <= q + 4'b0001;
    end
end

assign flag = (q == 4'b0111);

endmodule

