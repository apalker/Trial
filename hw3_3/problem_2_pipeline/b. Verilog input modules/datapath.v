module datapath (
    input wire clka, clkb, Restart,
    input wire [3:0] new_Vdata, new_Wdata, new_Xdata, new_Ydata,
    input wire ToLoad_V, ToLoad_W, ToLoad_X, ToLoad_Y,
    input wire ToLoad_R1, ToLoad_R2, ToLoad_Temp,
    input wire Pipeline_Full,
    output wire [5:0] M1_out, M2_out, M3_out
);
    // Stage 1 Registers
    reg [3:0] V_reg, W_reg, X_reg_S1, Y_reg_S1;

    // Stage 2 Registers (Holds S1 Sum and delayed X/Y)
    reg [5:0] S1_result_reg;
    reg [3:0] X_reg_S2, Y_reg_S2;

    // Stage 3 Registers (Holds S2 Sum and delayed Y)
    reg [5:0] S2_result_reg;
    reg [3:0] Y_reg_S3;

    // Output Capture Registers
    reg [5:0] M1_reg, M2_reg, M3_reg;
    reg [1:0] result_count;

    // The 3 Adders
    wire [5:0] adder1_out = V_reg + W_reg;
    wire [5:0] adder2_out = S1_result_reg + X_reg_S2;
    wire [5:0] adder3_out = S2_result_reg + Y_reg_S3;

    // Map to outputs
    assign M1_out = M1_reg;
    assign M2_out = M2_reg;
    assign M3_out = M3_reg;

    // CLKA - Phase A: Load fresh inputs into Stage 1
    always @ (negedge clka) begin
        if (Restart) begin
            V_reg <= 0; W_reg <= 0; 
            X_reg_S1 <= 0; Y_reg_S1 <= 0;
        end else begin
            if (ToLoad_V) V_reg <= new_Vdata;
            if (ToLoad_W) W_reg <= new_Wdata;
            if (ToLoad_X) X_reg_S1 <= new_Xdata;
            if (ToLoad_Y) Y_reg_S1 <= new_Ydata;
        end
    end

    // CLKB - Phase B: Shift pipeline and capture final output
    always @ (negedge clkb) begin
        if (Restart) begin
            S1_result_reg <= 0; X_reg_S2 <= 0; Y_reg_S2 <= 0;
            S2_result_reg <= 0; Y_reg_S3 <= 0;
            M1_reg <= 0; M2_reg <= 0; M3_reg <= 0;
            result_count <= 0;
        end else begin
            // Shift Stage 1 to Stage 2
            if (ToLoad_Temp) begin
                S1_result_reg <= adder1_out;
                X_reg_S2 <= X_reg_S1;
                Y_reg_S2 <= Y_reg_S1;
            end
            
            // Shift Stage 2 to Stage 3
            if (ToLoad_R1) begin
                S2_result_reg <= adder2_out;
                Y_reg_S3 <= Y_reg_S2;
            end
            
            // Capture Stage 3 Result
            if (ToLoad_R2 && Pipeline_Full) begin
                if (result_count == 2'd0) M1_reg <= adder3_out;
                else if (result_count == 2'd1) M2_reg <= adder3_out;
                else if (result_count == 2'd2) M3_reg <= adder3_out;
                
                result_count <= result_count + 1;
            end
        end
    end
endmodule
