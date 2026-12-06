`timescale 1ns / 1ps

module EE301DataFlow(
    input  logic       clk,
    input  logic       rst,
    input  logic [1:0] coin,

    output logic       vend,
    output logic       rtn_nickel,
    output logic       rtn_dime,
    output logic [1:0] state_dbg
);

    logic [1:0] state;

    logic D1;
    logic D0;

    wire s1 = state[1];
    wire s0 = state[0];

    wire x1 = coin[1];
    wire x0 = coin[0];

    assign D1 =
          (s1 & x1 & x0)
        | (s0 & ~s1 & ~x1)
        | (x0 & ~s1 & ~x1)
        | (s1 & ~s0 & ~x1 & ~x0);


    assign D0 =
          (s0 & s1 & x1)
        | (s0 & x0 & ~s1)
        | (~s0 & ~x0 & ~x1);

    wire vend_logic =
          (x1 & ~x0)
        | (s0 & s1 & ~x1)
        | (s1 & x0 & ~x1);


    wire nickel_logic =
          (s1 & x1 & ~x0)
        | (~s0 & x1 & ~x0)
        | (s0 & s1 & x0 & ~x1);


    wire dime_logic =
          (s0 & x1 & ~x0)
        | (s1 & x1 & ~x0);


    assign vend       = rst ? 1'b0 : vend_logic;
    assign rtn_nickel = rst ? 1'b0 : nickel_logic;
    assign rtn_dime   = rst ? 1'b0 : dime_logic;


    assign state_dbg = state;

    always_ff @(posedge clk) begin

        if (rst)
            state <= 2'b00;     

        else begin
            state[1] <= D1;
            state[0] <= D0;
        end

    end

endmodule