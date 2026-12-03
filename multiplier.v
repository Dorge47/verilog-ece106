module multiplier(
    input        clk,
    input        rst,       
    input        st,
    input        M,
    output       K,         
    output reg   Done,
    output reg   Load,
    output reg   Ad,
    output reg   Sh,
    output [3:0] cont       
);

    parameter S0 = 2'd0, S1 = 2'd1, S2 = 2'd2, S3 = 2'd3;
    reg [1:0] q, ns;

    
    counter inst(.clk(clk), .sh(Sh), .reset(q == S0), .q(cont), .flag(K));

    always @(*) begin
        ns   = q;
        Load = 1'b0;
        Ad   = 1'b0;
        Sh   = 1'b0;
        Done = 1'b0;

        case (q)
            S0: begin
                if (st) begin
                    Load = 1'b1;
                    ns   = S1;
                end else
                    ns   = S0;
            end

            S1: begin
                if (M) begin
                    Ad = 1'b1;
                    ns = S2;
                end else begin
                    Sh = 1'b1;
                    ns = K ? S3 : S1;
                end
            end

            S2: begin
                Sh = 1'b1;
                ns = K ? S3 : S1;
            end

            S3: begin
                Done = 1'b1;
                ns   = S0;
            end

            default: ns = S0;
        endcase
    end

    
    always @(posedge clk or posedge rst) begin
        if (rst) q <= S0;
        else     q <= ns;
    end

endmodule

 