module fsm (
    input wire clka, clkb, Restart, Start_Pipeline,
    output reg ToLoad_V, ToLoad_W, ToLoad_X, ToLoad_Y,
    output reg ToLoad_R1, ToLoad_R2, ToLoad_Temp,
    output reg Pipeline_Full
);
    reg [2:0] state;
    reg [1:0] count;

    // State Transitions
    always @ (negedge clka) begin
        if (Restart) begin 
            state <= 0; count <= 0; 
        end else case (state)
            0: if (Start_Pipeline) state <= 1; // FILL 1 (Load Inputs)
            1: state <= 2;                     // FILL 2 (Shift to Stage 1)
            2: state <= 3;                     // FILL 3 (Shift to Stage 2)
            3: state <= 4;                     // RUN   (Shift to Stage 3 & Capture!)
            4: if (count == 2) state <= 5; else count <= count + 1;
            5: state <= 6;                     // FLUSH 1
            6: state <= 0;                     // DONE
            default: state <= 0;
        endcase
    end

    // Output Control Signals
    always @ (*) begin
        {ToLoad_V, ToLoad_W, ToLoad_X, ToLoad_Y, ToLoad_Temp, ToLoad_R1, ToLoad_R2, Pipeline_Full} = 8'b0;

        case (state)
            1: begin 
                ToLoad_V=1; ToLoad_W=1; ToLoad_X=1; ToLoad_Y=1; 
                ToLoad_Temp=1; 
            end
            2: begin 
                ToLoad_V=1; ToLoad_W=1; ToLoad_X=1; ToLoad_Y=1; 
                ToLoad_Temp=1; ToLoad_R1=1; 
            end
            3: begin 
                // M1 is now entering Stage 3. Keep shifting.
                ToLoad_V=1; ToLoad_W=1; ToLoad_X=1; ToLoad_Y=1; 
                ToLoad_Temp=1; ToLoad_R1=1; ToLoad_R2=1; 
            end
            4: begin 
                // M1 has reached the end! Assert Pipeline_Full to capture it.
                ToLoad_V=1; ToLoad_W=1; ToLoad_X=1; ToLoad_Y=1; 
                ToLoad_Temp=1; ToLoad_R1=1; ToLoad_R2=1; 
                Pipeline_Full=1; 
            end
            5, 6: begin 
                // Pipeline_Full goes back to 0 so we don't overwrite our 3 saved results
                ToLoad_Temp=1; ToLoad_R1=1; ToLoad_R2=1; 
            end
            default: ;
        endcase
    end
endmodule
