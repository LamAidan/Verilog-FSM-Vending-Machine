`timescale 1ns / 1ps

module Lab3SimulationSources;

    logic clk;
    logic rst;
    logic [1:0] coin;

    logic vend;
    logic rtn_nickel;
    logic rtn_dime;
    logic [1:0] state_dbg;


    localparam logic [1:0]
        NICKEL  = 2'b00,
        DIME    = 2'b01,
        QUARTER = 2'b10,
        INVALID = 2'b11;


    localparam logic [1:0]
        A = 2'b00,
        B = 2'b01,
        C = 2'b10,
        D = 2'b11;


    Lab3DesignSource uut (
        .clk(clk),
        .rst(rst),
        .coin(coin),

        .vend(vend),
        .rtn_nickel(rtn_nickel),
        .rtn_dime(rtn_dime),
        .state_dbg(state_dbg)
    );


    initial begin
        clk = 0;

        forever #5 clk = ~clk;
    end


    task automatic reset_machine;

        begin
            rst  = 1;
            coin = INVALID;

            @(posedge clk);
            #1;

            rst = 0;

            assert (state_dbg == A)
                else $error("RESET FAILED");

            assert ({vend, rtn_nickel, rtn_dime} == 3'b000)
                else $error("RESET OUTPUT FAILED");
        end

    endtask

    task automatic insert_coin(
        input logic [1:0] selected_coin,
        input logic [1:0] expected_state,
        input logic [2:0] expected_output
    );

        begin

            @(negedge clk);

            coin = selected_coin;

            #1;

            assert ({vend, rtn_nickel, rtn_dime} == expected_output)
                else $error("OUTPUT ERROR");


            @(posedge clk);

            #1;

            assert (state_dbg == expected_state)
                else $error("STATE ERROR");

            coin = INVALID;

        end

    endtask


    initial begin

        rst  = 1;
        coin = INVALID;

        reset_machine();

        insert_coin(NICKEL, B, 3'b000);

        insert_coin(NICKEL, C, 3'b000);

        insert_coin(NICKEL, D, 3'b000);

        insert_coin(DIME, A, 3'b110);

        reset_machine();

        insert_coin(DIME, C, 3'b000);

        insert_coin(DIME, A, 3'b100);

        reset_machine();

        insert_coin(QUARTER, A, 3'b110);

        reset_machine();

        insert_coin(NICKEL, B, 3'b000);

        insert_coin(QUARTER, A, 3'b101);

        reset_machine();

        insert_coin(DIME, C, 3'b000);

        insert_coin(QUARTER, A, 3'b111);

        reset_machine();

        @(negedge clk);

        coin = INVALID;

        @(posedge clk);

        #1;

        assert (state_dbg == A)
            else $error("INVALID INPUT CHANGED STATE");

        assert ({vend, rtn_nickel, rtn_dime} == 3'b000)
            else $error("INVALID INPUT CAUSED OUTPUT");


        $display("==============================");
        $display("ALL LAB 3 TESTS PASSED");
        $display("==============================");


        $finish;

    end

endmodule