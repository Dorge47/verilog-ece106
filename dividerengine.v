module divider_fsm (
	input wire clk,             // clock
	input wire reset,           // reset
	input wire div_start,       // div_start (division start)
	input wire negative_flag,   // negative_flag (1 == subtraction went below 0)
	input wire counter_done,    // counter_done (1 == all steps finished)
	output reg [1:0] state,     // S0, S1, S2, & S3 (current state)
	output reg load,            // load
	output reg shift,           // shift
	output reg sub,             // sub (subtract)
	output reg restore,         // restore (restore if negative)
	output reg inc_count,       // in_count (increment counter)
	output reg div_done         // div_done (division finished)
);
	
	parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;   // IDLE, INIT, CALC, DONE

	reg [1:0] next_state;   // next state

	always @(posedge clk or posedge reset) begin
		if (reset)
			state <= S0;          // reset returns to IDLE
		else
			state <= next_state   // go to next state
	end

	always @(*) begin
		next_state = state;   // default values (1-bit value of 0)
		load = 1'b0;
		shift = 1'b0;
		sub = 1'b0;
		restore = 1'b0;
		inc_count = 1'b0;
		div_done = 1'b0;

		case (state)
			S0: begin   // IDLE
				if (div_start) begin
					load = 1'b1;       // load inputs & clear loop counter
					next_state = S1;   // move to INIT on next clock 
				end
			end

			S1: begin   // INIT
				if (div_start)
					next_state = S2;   // move to CALC when st is high
				else
					next_state = S1;   // stay in INIT while st is low
			end

			S2: begin   // CALC
				shift = 1'b1;                          // shift left
				sub = 1'b1;                            // subtract divisor
				restore = negative_flag;               // restore only if result went negative
				inc_count = ~counter_done;             // keep counting while count == 0
				div_done = counter_done;               // done when count == 1
				next_state = counter_done ? S3 : S2;   // move to DONE if finished, else repeat CALC
			end

			S3: begin   // DONE
				if (div_start) begin
					div_done = 1'b1;   // keep done asserted while st stays high
					next_state = S3;
				end else begin
					next_state = S0;   // handshake complete; return to IDLE
				end
			end

			default: begin
				next_state = S0;   // if state ever hits invalid code
			end
		endcase
	end
endmodule





























				