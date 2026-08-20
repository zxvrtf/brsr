module top(input clk, input key_a, input key_b, output wire ledr, output wire ledg, output wire ledb);
    reg [2:0] leds;
    reg previous_key_a_state, previous_key_b_state;
    initial begin
        leds <= 3'b110;
        previous_key_a_state <= 1'b1;
        previous_key_b_state <= 1'b1;
    end
    assign ledr = leds[0];
    assign ledg = leds[1];
    assign ledb = leds[2];
    always @(posedge clk) begin
        if (previous_key_a_state == 1'b1 && !key_a) begin
            previous_key_a_state <= 1'b0;
            //leds <= {leds[1:0], leds[2]};
        end
        if (previous_key_a_state == 1'b0 && key_a) begin
            previous_key_a_state <= 1'b1;
        end

        if (previous_key_b_state == 1'b1 && !key_b) begin
            previous_key_b_state <= 1'b0;
            //leds <= {leds[0], leds[2:1]};
        end
        if (previous_key_b_state == 1'b0 && key_b) begin
            previous_key_b_state <= 1'b1;
        end
    end

endmodule
