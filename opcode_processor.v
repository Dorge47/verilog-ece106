module opcode_processor (input wire [2:0] opcode, output wire iterative, mul, div, err, output wire [2:0] op_out);
    // component is combinatorial so we use wire inputs/outputs and assign statements for outputs
    assign err = ~opcode[2] & ~opcode[1] & ~opcode[0]; // opcode is 000
    assign mul = ~opcode[2] & opcode[1] & opcode[0]; // 011
    assign div = opcode[2] & ~opcode[1] & ~opcode[0]; // 100
    assign iterative = (~opcode[2] & opcode[1] & opcode[0]) || (opcode[2] & ~opcode[1] & ~opcode[0]); // multiply or divide
    assign op_out = opcode; // pass opcode on to ALU core since we don't have outputs indicating addition or subtraction
endmodule
