module fsm(
    input clka, clkb,
    input Restart,
    input LoadPattern, LoadTest, Enter,
    input SAME,
    output reg SaveTempPat, SavePattern,
    output reg SaveTempTest, SaveTest,
    output reg MATCH, ERROR
);

parameter IDLE       = 3'd0;
parameter LOAD_PAT   = 3'd1;
parameter HOLD_PAT   = 3'd2;
parameter WAIT_STATE = 3'd3;
parameter LOAD_TEST  = 3'd4;
parameter HOLD_TEST  = 3'd5;
parameter CHECK      = 3'd6;
parameter DONE       = 3'd7;

reg [2:0] state;

always @(negedge clka) begin
    if (Restart) begin
        state <= IDLE;
        MATCH <= 0;
        ERROR <= 0;
    end else begin
        case (state)
            IDLE: begin
                if (LoadPattern) state <= LOAD_PAT;
                else if (LoadTest) state <= LOAD_TEST;
            end
            LOAD_PAT: begin
                if (Enter) state <= HOLD_PAT;
            end
            HOLD_PAT: begin
                state <= WAIT_STATE;
            end
            WAIT_STATE: begin
                if (LoadTest) state <= LOAD_TEST;
            end
            LOAD_TEST: begin
                if (Enter) state <= HOLD_TEST;
            end
            HOLD_TEST: begin
                state <= CHECK;
            end
            CHECK: begin
                if (SAME) begin
                    MATCH <= 1;
                    ERROR <= 0;
                end else begin
                    MATCH <= 0;
                    ERROR <= 1;
                end
                state <= DONE;
            end
            DONE: begin
                if (LoadTest) state <= LOAD_TEST;
            end
            default: state <= IDLE;
        endcase
    end
end

always @(*) begin
    SaveTempPat  = 0;
    SavePattern  = 0;
    SaveTempTest = 0;
    SaveTest     = 0;

    case (state)
        LOAD_PAT:  SaveTempPat  = 1;
        HOLD_PAT:  SavePattern  = 1;
        LOAD_TEST: SaveTempTest = 1;
        HOLD_TEST: SaveTest     = 1;
        default: begin
            SaveTempPat  = 0;
            SavePattern  = 0;
            SaveTempTest = 0;
            SaveTest     = 0;
        end
    endcase
end

endmodule