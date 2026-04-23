module accumulator_fsm (
    input wire clka,
    input wire Restart,
    input wire Add_NewX_NewY,
    input wire Add_NewX_Accum,

    output reg To_LoadX,
    output reg To_LoadY,
    output reg To_LoadTemp,
    output reg AccumControl
);

    parameter IDLE = 3'd0;
    parameter LOAD_AB = 3'd1;    
    parameter ADD_AB = 3'd2;
    parameter LOAD_C = 3'd3;
    parameter ADD_C = 3'd4;
    parameter LOAD_D = 3'd5;
    parameter ADD_D = 3'd6;
    
    reg [2:0] state, next_state;

    // 1. Sequential Block: ONLY updates the 'state' register
    always @ (negedge clka) begin
        if (Restart)
            state <= IDLE;  // Reset the current state
        else
            state <= next_state; // Move to the calculated next state
    end

    // 2. Combinational Block: Logic for next_state and outputs
    always @(*) begin
        // Default values to prevent latches
        To_LoadX = 0;
        To_LoadY = 0;
        To_LoadTemp = 0;
        AccumControl = 0;
        next_state = state;

        case (state)
            IDLE: begin
                if (Add_NewX_NewY) next_state = LOAD_AB;
            end

            LOAD_AB: begin
                To_LoadX = 1;
                To_LoadY = 1;
                AccumControl = 0;
                next_state = ADD_AB;
            end

            ADD_AB: begin
                To_LoadTemp = 1;
                if (Add_NewX_Accum) next_state = LOAD_C;
            end

            LOAD_C: begin
                To_LoadX = 1;
                To_LoadY = 1;
                AccumControl = 1;
                next_state = ADD_C;
            end

            ADD_C: begin
                To_LoadTemp = 1;
                if (Add_NewX_Accum) next_state = LOAD_D;
            end

            LOAD_D: begin
                To_LoadX = 1;
                To_LoadY = 1;
                AccumControl = 1;
                next_state = ADD_D;
            end

            ADD_D: begin
                To_LoadTemp = 1;
                next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end
endmodule