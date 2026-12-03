module input_registers (input wire [15:0] operands_in, input wire [2:0] opcode_in, input wire clk, reset, input_entered_in, input_ready_in, output reg [15:0] operands_out, output reg [2:0] opcode_out, output wire input_entered_out, input_ready_out);
    // component is both sequential and combinatorial
    assign input_entered_out = input_entered_in;
    assign input_ready_out = input_ready_in;
    always @(posedge clk or negedge reset) begin
        if (~reset) begin
            operands_out <= 16'b0;
            opcode_out <= 3'b0;
        end
        else if (input_entered_in && input_ready_in) begin
            operands_out <= operands_in;
            opcode_out <= opcode_in;
        end
    end
endmodule
