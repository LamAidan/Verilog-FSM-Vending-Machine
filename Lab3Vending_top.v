`timescale 1ns / 1ps

module Lab3Vending_top(
    input  logic       clk,
    input  logic       btnC,     
    input  logic       btnU,    
    input  logic [1:0] sw,       
    output logic [4:0] led
);

    logic btnC_sync1;
    logic btnC_sync2;

    logic btnU_sync1;
    logic btnU_sync2;

    always_ff @(posedge clk) begin
        btnC_sync1 <= btnC;
        btnC_sync2 <= btnC_sync1;

        btnU_sync1 <= btnU;
        btnU_sync2 <= btnU_sync1;
    end

    logic [19:0] debounce_count;
    logic btnC_debounced;
    logic btnC_previous;

    always_ff @(posedge clk) begin

        if (btnU_sync2) begin
            debounce_count <= 20'd0;
            btnC_debounced <= 1'b0;
            btnC_previous  <= 1'b0;
        end

        else begin

            if (btnC_sync2 == btnC_debounced) begin
                debounce_count <= 20'd0;
            end

            else begin

                if (&debounce_count) begin
                    btnC_debounced <= btnC_sync2;
                    debounce_count <= 20'd0;
                end

                else begin
                    debounce_count <= debounce_count + 1'b1;
                end
            end

            btnC_previous <= btnC_debounced;
        end
    end


    wire coin_pulse =
        btnC_debounced & ~btnC_previous;


    logic [1:0] coin_event;

    assign coin_event =
        coin_pulse ? sw : 2'b11;


    logic vend;
    logic rtn_nickel;
    logic rtn_dime;

    logic [1:0] state_dbg;


    Lab3DesignSource vending_machine (
        .clk(clk),
        .rst(btnU_sync2),
        .coin(coin_event),

        .vend(vend),
        .rtn_nickel(rtn_nickel),
        .rtn_dime(rtn_dime),

        .state_dbg(state_dbg)
    );


    logic [25:0] led_timer;

    logic vend_visible;
    logic nickel_visible;
    logic dime_visible;


    always_ff @(posedge clk) begin

        if (btnU_sync2) begin

            led_timer       <= 26'd0;

            vend_visible    <= 1'b0;
            nickel_visible  <= 1'b0;
            dime_visible    <= 1'b0;

        end

        else if (coin_pulse) begin

            vend_visible   <= vend;
            nickel_visible <= rtn_nickel;
            dime_visible   <= rtn_dime;

            led_timer <= 26'd50_000_000;

        end

        else if (led_timer != 0) begin

            led_timer <= led_timer - 1'b1;

        end

        else begin

            vend_visible   <= 1'b0;
            nickel_visible <= 1'b0;
            dime_visible   <= 1'b0;

        end
    end


    assign led[0] = vend_visible;
    assign led[1] = nickel_visible;
    assign led[2] = dime_visible;

    assign led[3] = state_dbg[0];
    assign led[4] = state_dbg[1];

endmodule