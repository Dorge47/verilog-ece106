module fault_detector (input wire bad_opcode, div, input wire [7:0] divisor, output wire fault);
    // component is combinatorial so we use wire inputs/outputs and assign statements for outputs
    assign fault = bad_opcode || (div && (divisor == 8'b0));
endmodule
