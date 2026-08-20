module looped_bidirectional_shit_register #(parameter WIDTH = 8, parameter DEFAULT_VALUE = 0) (
    input clk,
    input rst,
    input ring_en,
    input [1:0] mode, // 00 - HOLD, 01 - SHIFT LEFT, 10 - SHIFT RIGHT, 11 - PARALLEL LOAD
    input serial_in_left,
    input serial_in_right,
    input [WIDTH-1:0] data_in,
    output [WIDTH-1:0] q,
    output serial_out_left,
    output serial_out_right
);
localparam MODE_HOLD  = 2'b00;
localparam MODE_RIGHT = 2'b01;
localparam MODE_LEFT  = 2'b10;
localparam MODE_LOAD  = 2'b11;

reg [WIDTH-1:0] storage;
initial storage <= DEFAULT_VALUE;
assign q = storage;
assign serial_out_left = storage[WIDTH-1];
assign serial_out_right = storage[0];

always @(posedge clk) begin
    if (rst) begin
        storage <= DEFAULT_VALUE;
    end else begin
        case(mode)
            MODE_RIGHT: begin
                if (ring_en) begin
                    storage <= {storage[0], storage[WIDTH-1:1]};
                end else begin
                    storage <= {serial_in_right, storage[WIDTH-1:1]};

                end
            end
            MODE_LEFT: begin
                if (ring_en) begin
                    storage <= {storage[WIDTH-2:0], storage[WIDTH-1]};
                end else begin
                    storage <= {storage[WIDTH-2:0], serial_in_left};
                end
            end
            MODE_LOAD: begin
                storage <= data_in;
            end
            default: ;
        endcase
    end
end
endmodule
