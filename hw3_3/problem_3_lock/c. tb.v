`timescale 1ns/1ps
module tb;

reg clka, clkb;
reg Restart, LoadPattern, LoadTest, Enter;
reg A, B, C, D;
wire MATCH, ERROR;

top DUT (
    .clka(clka), .clkb(clkb),
    .Restart(Restart),
    .LoadPattern(LoadPattern),
    .LoadTest(LoadTest),
    .Enter(Enter),
    .A(A), .B(B), .C(C), .D(D),
    .MATCH(MATCH), .ERROR(ERROR)
);

initial begin
    clka = 1; clkb = 0;
    forever begin
        #40 clka = 0;
        #10 clkb = 1;
        #40 clkb = 0;
        #10 clka = 1;
    end
end

task do_reset;
begin
    Restart = 1; LoadPattern = 0; LoadTest = 0; Enter = 0;
    A = 0; B = 0; C = 0; D = 0;
    repeat(4) @(negedge clka);
    #5; Restart = 0;
    repeat(2) @(negedge clka);
end
endtask

task load_pattern;
    input pa, pb;
begin
    @(negedge clka); #5;
    LoadPattern = 1; A = pa; B = pb;
    @(negedge clka); #5;
    Enter = 1;
    @(negedge clkb); #5;
    @(negedge clka); #5;
    Enter = 0; LoadPattern = 0;
    repeat(2) @(negedge clka);
end
endtask

task load_test;
    input tc, td;
begin
    @(negedge clka); #5;
    LoadTest = 1; C = tc; D = td;
    @(negedge clka); #5;
    Enter = 1;
    @(negedge clkb); #5;
    @(negedge clka); #5;
    Enter = 0; LoadTest = 0;
    repeat(4) @(negedge clka);
end
endtask

initial begin
    $display("--- Test 1: Pattern=11, Test=11, expect MATCH ---");
    do_reset;
    load_pattern(1, 1);
    load_test(1, 1);
    $display("MATCH=%b ERROR=%b (expect MATCH=1 ERROR=0)", MATCH, ERROR);

    $display("--- Test 2: Pattern=10, Test=01, expect ERROR ---");
    do_reset;
    load_pattern(1, 0);
    load_test(0, 1);
    $display("MATCH=%b ERROR=%b (expect MATCH=0 ERROR=1)", MATCH, ERROR);

    $display("--- Test 3: Pattern=00, Test=00, expect MATCH ---");
    do_reset;
    load_pattern(0, 0);
    load_test(0, 0);
    $display("MATCH=%b ERROR=%b (expect MATCH=1 ERROR=0)", MATCH, ERROR);

    $display("--- Simulation complete ---");
    $finish;
end

endmodule