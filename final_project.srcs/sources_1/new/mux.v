`timescale 1ns / 1ps

module multibit_mux #(parameter NUM_INPUTS = 2, parameter BUS_WIDTH  = 4)(
    input  [NUM_INPUTS-1:0][BUS_WIDTH-1:0] data_in,
    input  [$clog2(NUM_INPUTS)-1:0] select_in,
    output reg [BUS_WIDTH-1:0] data_out
);
    always @(*) begin
        // Default output value
        data_out = {BUS_WIDTH{1'b0}};

        // Select the chosen input
        data_out = data_in[select_in];
    end
endmodule