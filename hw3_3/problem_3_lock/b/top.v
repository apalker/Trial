module top(
    input clka, clkb,
    input Restart,
    input LoadPattern, LoadTest, Enter,
    input A, B, C, D,
    output MATCH, ERROR
);

wire SaveTempPat, SavePattern;
wire SaveTempTest, SaveTest;
wire SAME;

fsm FSM_UNIT (
    .clka(clka), .clkb(clkb),
    .Restart(Restart),
    .LoadPattern(LoadPattern),
    .LoadTest(LoadTest),
    .Enter(Enter),
    .SAME(SAME),
    .SaveTempPat(SaveTempPat),
    .SavePattern(SavePattern),
    .SaveTempTest(SaveTempTest),
    .SaveTest(SaveTest),
    .MATCH(MATCH),
    .ERROR(ERROR)
);

datapath DP_UNIT (
    .clka(clka), .clkb(clkb),
    .Restart(Restart),
    .A(A), .B(B), .C(C), .D(D),
    .SaveTempPat(SaveTempPat),
    .SavePattern(SavePattern),
    .SaveTempTest(SaveTempTest),
    .SaveTest(SaveTest),
    .SAME(SAME)
);

endmodule