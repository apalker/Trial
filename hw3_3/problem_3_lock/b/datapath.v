module datapath(
    input clka, clkb,
    input Restart,
    input A, B, C, D,
    input SaveTempPat, SavePattern,
    input SaveTempTest, SaveTest,
    output reg SAME
);

reg TempA, TempB;
reg PatternA, PatternB;
reg TempC, TempD;
reg TestC, TestD;

wire xorA, xorB;

always @(negedge clka) begin
    if (Restart) begin
        TempA <= 0; TempB <= 0;
        TempC <= 0; TempD <= 0;
    end else begin
        if (SaveTempPat) begin
            TempA <= A;
            TempB <= B;
        end
        if (SaveTempTest) begin
            TempC <= C;
            TempD <= D;
        end
    end
end

always @(negedge clkb) begin
    if (Restart) begin
        PatternA <= 0; PatternB <= 0;
        TestC    <= 0; TestD    <= 0;
    end else begin
        if (SavePattern) begin
            PatternA <= TempA;
            PatternB <= TempB;
        end
        if (SaveTest) begin
            TestC <= TempC;
            TestD <= TempD;
        end
    end
end

assign xorA = PatternA ^ TestC;
assign xorB = PatternB ^ TestD;

always @(*) begin
    SAME = ~(xorA | xorB);
end

endmodule