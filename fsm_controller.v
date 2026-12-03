module fsm_controller (input wire reset, clk, input_entered, iterative, fault, engine_done, output_ready, output reg input_ready, engine_start, output_entered);
    // component is stateful so we use registers for values that change with the state
    reg [1:0] state;
    always @(posedge clk or negedge reset) begin
        if (~reset) begin
            state <= 2'b0;
            input_ready <= 0;
            engine_start <= 0;
            output_entered <= 0;
        end
        else begin
            // set all outputs to zero, the case statement below will raise the relevant output flags for each case
            input_ready <= 0;
            engine_start <= 0;
            output_entered <= 0;
            case (state)
                // IDLE
                2'b0: if (input_entered && input_ready) begin // strangely, the controller needs to check its own output before leaving IDLE. Otherwise it can jump straight to DECODE after a reset and never raise input_ready
                        state <= 2'b1;
                    end
                    else begin
                        input_ready <= 1;
                    end
                // DECODE
                2'b1: if (fault) begin
                        output_entered <= 1;
                        state <= 2'b10;
                    end
                    else begin
                        if (iterative) begin
                            engine_start <= 1;
                            state <= 2'b11;
                        end
                        else begin
                            output_entered <= 1;
                            state <= 2'b10;
                        end
                    end
                // WAIT
                2'b11: if (engine_done) begin
                        output_entered <= 1;
                        state <= 2'b10;
                    end
                // OUTPUT
                2'b10: if (output_ready) begin
                        input_ready <= 1;
                        state <= 2'b0;
                    end
                    else begin
                        output_entered <= 1;
                    end
            endcase
        end
    end
endmodule
