`timescale 1ns / 1ps

module Lab3DesignSource(
    input  logic       clk,
    input  logic       rst,
    input  logic [1:0] coin,

    output logic       vend,
    output logic       rtn_nickel,
    output logic       rtn_dime,
    output logic [1:0] state_dbg
);

    localparam logic [1:0]
        A = 2'b00,  
        B = 2'b01,  
        C = 2'b10,  
        D = 2'b11;  

    logic [1:0] state;
    logic [1:0] next_state;

    assign state_dbg = state;

    always_ff @(posedge clk) begin
        if (rst)
            state <= A;
        else
            state <= next_state;
    end


    always_comb begin

        next_state = state;

        vend       = 1'b0;
        rtn_nickel = 1'b0;
        rtn_dime   = 1'b0;


        case (state)

            A: begin
                case (coin)

                    2'b00: begin       
                        next_state = B;
                    end

                    2'b01: begin      
                        next_state = C;
                    end

                    2'b10: begin       
                        next_state = A;
                        vend = 1'b1;
                        rtn_nickel = 1'b1;
                    end

                    2'b11: begin     
                        next_state = A;
                    end

                endcase
            end

            B: begin
                case (coin)

                    2'b00: begin
                        next_state = C;
                    end

                    2'b01: begin
                        next_state = D;
                    end

                    2'b10: begin
                        next_state = A;
                        vend = 1'b1;
                        rtn_dime = 1'b1;
                    end

                    2'b11: begin
                        next_state = B;
                    end

                endcase
            end

            C: begin
                case (coin)

                    2'b00: begin
                        next_state = D;
                    end

                    2'b01: begin
                        next_state = A;
                        vend = 1'b1;
                    end

                    2'b10: begin
                        next_state = A;
                        vend = 1'b1;
                        rtn_nickel = 1'b1;
                        rtn_dime = 1'b1;
                    end

                    2'b11: begin
                        next_state = C;
                    end

                endcase
            end

            D: begin
                case (coin)

                    2'b00: begin
                        next_state = A;
                        vend = 1'b1;
                    end

                    2'b01: begin
                        next_state = A;
                        vend = 1'b1;
                        rtn_nickel = 1'b1;
                    end

                    2'b10: begin
                        next_state = B;
                        vend = 1'b1;
                        rtn_nickel = 1'b1;
                        rtn_dime = 1'b1;
                    end

                    2'b11: begin
                        next_state = D;
                    end

                endcase
            end

            default: begin
                next_state = A;

                vend       = 1'b0;
                rtn_nickel = 1'b0;
                rtn_dime   = 1'b0;
            end

        endcase
    end

endmodule