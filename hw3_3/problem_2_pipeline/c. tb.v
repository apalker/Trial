module tb; 
    reg clka, clkb, Restart, Start_Pipeline;
    reg [3:0] new_Vdata, new_Wdata, new_Xdata, new_Ydata;
    wire [5:0] M1_out, M2_out, M3_out;

    // Instantiate the Top Module
    top DUT (
        .clka(clka), .clkb(clkb),
        .Restart(Restart), .Start_Pipeline(Start_Pipeline),
        .new_Vdata(new_Vdata), .new_Wdata(new_Wdata),
        .new_Xdata(new_Xdata), .new_Ydata(new_Ydata),
        .M1_out(M1_out), .M2_out(M2_out), .M3_out(M3_out)
    );

    // Two-Phase Clock Generation
    initial {clka, clkb} = 2'b00;
    always begin
        #10 clka = 1; #10 clka = 0; 
        #10 clkb = 1; #10 clkb = 0; 
    end

    // Test Sequence
    initial begin
        // 1. Initialize System
        Restart = 1; Start_Pipeline = 0;
        new_Vdata = 0; new_Wdata = 0; new_Xdata = 0; new_Ydata = 0;

        @(negedge clka);
        Restart = 0;

        // 2. Pulse Start_Pipeline. 
        // The FSM captures this and will enter State 1 on the NEXT clock.
        @(negedge clka);
        Start_Pipeline = 1;  

        // 3. NOW the FSM is in State 1. ToLoad_V is 1.
        // We put M1 on the wires so the Datapath catches it at the end of this cycle.
        @(negedge clka);
        Start_Pipeline = 0; 
        new_Vdata = 4'd1; new_Wdata = 4'd2; // M1
        new_Xdata = 4'd1; new_Ydata = 4'd2;

        // 4. FSM is in State 2. Datapath just captured M1. 
        // We put M2 on the wires to be caught next.
        @(negedge clka);
        new_Vdata = 4'd2; new_Wdata = 4'd3; // M2
        new_Xdata = 4'd2; new_Ydata = 4'd3;

        // 5. FSM is in State 3. Datapath just captured M2.
        // We put M3 on the wires to be caught next.
        @(negedge clka);
        new_Vdata = 4'd3; new_Wdata = 4'd4; // M3
        new_Xdata = 4'd3; new_Ydata = 4'd4;

        // 6. FSM enters State 4. Datapath just captured M3. 
        // Input loading is done, so we clear the wires.
        @(negedge clka);
        new_Vdata = 0; new_Wdata = 0; 
        new_Xdata = 0; new_Ydata = 0;

        // Wait for the pipeline to flush all results to the outputs
        repeat(8) @(negedge clka);

        // Print Final Results and Stop
        $display("Final: M1=%0d (Expected 6), M2=%0d (Expected 10), M3=%0d (Expected 14)", 
                  M1_out, M2_out, M3_out);
        $finish;
    end
endmodule
