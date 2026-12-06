`timescale 1ns / 1ps

module EE301StructuralVersions(
    input  logic       clk,
    input  logic       rst,
    input  logic [1:0] coin,

    output logic       vend,
    output logic       rtn_nickel,
    output logic       rtn_dime,
    output logic [1:0] state_dbg
);

    logic s1;
    logic s0;

    logic D1;
    logic D0;

    wire x1 = coin[1];
    wire x0 = coin[0];

    logic ns1;
    logic ns0;
    logic nx1;
    logic nx0;
    logic nrst;


    NOT_GATE G_NOT1 (
        .a(s1),
        .y(ns1)
    );

    NOT_GATE G_NOT2 (
        .a(s0),
        .y(ns0)
    );

    NOT_GATE G_NOT3 (
        .a(x1),
        .y(nx1)
    );

    NOT_GATE G_NOT4 (
        .a(x0),
        .y(nx0)
    );

    NOT_GATE G_NOT5 (
        .a(rst),
        .y(nrst)
    );

    logic D1_term1;
    logic D1_term2;
    logic D1_term3;
    logic D1_term4;


    AND3_GATE D1_AND1 (
        .a(s1),
        .b(x1),
        .c(x0),
        .y(D1_term1)
    );


    AND3_GATE D1_AND2 (
        .a(s0),
        .b(ns1),
        .c(nx1),
        .y(D1_term2)
    );


    AND3_GATE D1_AND3 (
        .a(x0),
        .b(ns1),
        .c(nx1),
        .y(D1_term3)
    );


    AND4_GATE D1_AND4 (
        .a(s1),
        .b(ns0),
        .c(nx1),
        .d(nx0),
        .y(D1_term4)
    );


    OR4_GATE D1_OR (
        .a(D1_term1),
        .b(D1_term2),
        .c(D1_term3),
        .d(D1_term4),
        .y(D1)
    );

    logic D0_term1;
    logic D0_term2;
    logic D0_term3;


    AND3_GATE D0_AND1 (
        .a(s0),
        .b(s1),
        .c(x1),
        .y(D0_term1)
    );


    AND3_GATE D0_AND2 (
        .a(s0),
        .b(x0),
        .c(ns1),
        .y(D0_term2)
    );


    AND3_GATE D0_AND3 (
        .a(ns0),
        .b(nx0),
        .c(nx1),
        .y(D0_term3)
    );


    OR3_GATE D0_OR (
        .a(D0_term1),
        .b(D0_term2),
        .c(D0_term3),
        .y(D0)
    );

    logic vend_term1;
    logic vend_term2;
    logic vend_term3;
    logic vend_raw;


    AND2_GATE VEND_AND1 (
        .a(x1),
        .b(nx0),
        .y(vend_term1)
    );


    AND3_GATE VEND_AND2 (
        .a(s0),
        .b(s1),
        .c(nx1),
        .y(vend_term2)
    );


    AND3_GATE VEND_AND3 (
        .a(s1),
        .b(x0),
        .c(nx1),
        .y(vend_term3)
    );


    OR3_GATE VEND_OR (
        .a(vend_term1),
        .b(vend_term2),
        .c(vend_term3),
        .y(vend_raw)
    );

    logic nickel_term1;
    logic nickel_term2;
    logic nickel_term3;
    logic nickel_raw;


    AND3_GATE NICKEL_AND1 (
        .a(s1),
        .b(x1),
        .c(nx0),
        .y(nickel_term1)
    );


    AND3_GATE NICKEL_AND2 (
        .a(ns0),
        .b(x1),
        .c(nx0),
        .y(nickel_term2)
    );


    AND4_GATE NICKEL_AND3 (
        .a(s0),
        .b(s1),
        .c(x0),
        .d(nx1),
        .y(nickel_term3)
    );


    OR3_GATE NICKEL_OR (
        .a(nickel_term1),
        .b(nickel_term2),
        .c(nickel_term3),
        .y(nickel_raw)
    );

    logic dime_term1;
    logic dime_term2;
    logic dime_raw;


    AND3_GATE DIME_AND1 (
        .a(s0),
        .b(x1),
        .c(nx0),
        .y(dime_term1)
    );


    AND3_GATE DIME_AND2 (
        .a(s1),
        .b(x1),
        .c(nx0),
        .y(dime_term2)
    );


    OR2_GATE DIME_OR (
        .a(dime_term1),
        .b(dime_term2),
        .y(dime_raw)
    );

    AND2_GATE VEND_RESET (
        .a(vend_raw),
        .b(nrst),
        .y(vend)
    );


    AND2_GATE NICKEL_RESET (
        .a(nickel_raw),
        .b(nrst),
        .y(rtn_nickel)
    );


    AND2_GATE DIME_RESET (
        .a(dime_raw),
        .b(nrst),
        .y(rtn_dime)
    );

    D_FLIP_FLOP STATE_BIT1 (
        .clk(clk),
        .rst(rst),
        .d(D1),
        .q(s1)
    );


    D_FLIP_FLOP STATE_BIT0 (
        .clk(clk),
        .rst(rst),
        .d(D0),
        .q(s0)
    );


    assign state_dbg = {s1, s0};

endmodule

module NOT_GATE(
    input  logic a,
    output logic y
);

    assign y = ~a;

endmodule



module AND2_GATE(
    input  logic a,
    input  logic b,
    output logic y
);

    assign y = a & b;

endmodule



module AND3_GATE(
    input  logic a,
    input  logic b,
    input  logic c,
    output logic y
);

    assign y = a & b & c;

endmodule



module AND4_GATE(
    input  logic a,
    input  logic b,
    input  logic c,
    input  logic d,
    output logic y
);

    assign y = a & b & c & d;

endmodule



module OR2_GATE(
    input  logic a,
    input  logic b,
    output logic y
);

    assign y = a | b;

endmodule



module OR3_GATE(
    input  logic a,
    input  logic b,
    input  logic c,
    output logic y
);

    assign y = a | b | c;

endmodule



module OR4_GATE(
    input  logic a,
    input  logic b,
    input  logic c,
    input  logic d,
    output logic y
);

    assign y = a | b | c | d;

endmodule

module D_FLIP_FLOP(
    input  logic clk,
    input  logic rst,
    input  logic d,
    output logic q
);

    always_ff @(posedge clk) begin

        if (rst)
            q <= 1'b0;

        else
            q <= d;

    end

endmodule