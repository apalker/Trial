module accumulator_datapath (
    input wire clka, clkb, Restart, // Added Restart here
    input wire [3:0] newX_data, newY_data,
    input wire To_LoadX, To_LoadY, To_LoadTemp, AccumControl,
    output wire [3:0] finale
);

    reg [3:0] X_reg, Y_reg, Accum_reg;
    wire [3:0] mux_out, adder_out;

    // Combinational Logic
    assign adder_out = X_reg + Y_reg;
    assign finale = Accum_reg;
    assign mux_out = AccumControl ? Accum_reg : newY_data;

    // Sequential Logic for clka (Inputs)
    always @ (negedge clka) begin
        if (Restart) begin
            X_reg <= 4'd0;
            Y_reg <= 4'd0;
        end else begin
            if (To_LoadX) X_reg <= newX_data;
            if (To_LoadY) Y_reg <= mux_out;
        end
    end

    // Sequential Logic for clkb (Accumulator)
    always @ (negedge clkb) begin
        if (Restart) begin
            Accum_reg <= 4'd0;
        end else begin
            if (To_LoadTemp) Accum_reg <= adder_out;
        end
    end

endmodule