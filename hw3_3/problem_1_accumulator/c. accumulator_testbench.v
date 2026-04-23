`timescale 1ns/1ps

module tb_accumulator();
    // 1. Create "Virtual Wires" for inputs and "Probes" for outputs
    reg clka, clkb, Restart, Add_NewX_NewY, Add_NewX_Accum;
    reg [3:0] newX, newY;
    wire [3:0] result;

    // 2. Instantiate the "Top" (The API)
    accumulator_top dut (
        .clka(clka), .clkb(clkb), .Restart(Restart),
        .Add_NewX_NewY(Add_NewX_NewY), .Add_NewX_Accum(Add_NewX_Accum),
        .newX_data(newX), .newY_data(newY),
        .finale(result)
    );

    // 3. Generate the 2-Phase Clock (The Heartbeat)
    initial {clka, clkb} = 2'b00;
    always begin
        #5  clka = 1; #10 clka = 0; // clka pulse
        #5  clkb = 1; #10 clkb = 0; // clkb pulse
        #5;                         // Gap to ensure no overlap
    end

    // 4. The Simulation Script (The User Actions)
    initial begin
        // Initialize everything
        {Restart, Add_NewX_NewY, Add_NewX_Accum} = 3'b000;
        {newX, newY} = 8'h00;
        
        // Reset the system
        #20 Restart = 1; #20 Restart = 0;
        
        // --- STEP 1: M1 (A=1, B=2) ---
        newX = 4'd1; newY = 4'd2;
        Add_NewX_NewY = 1; #40 Add_NewX_NewY = 0; 
        
        // --- STEP 2: Add C=1 ---
        #40 newX = 4'd1;
        Add_NewX_Accum = 1; #40 Add_NewX_Accum = 0;
        
        // --- STEP 3: Add D=2 ---
        #40 newX = 4'd2;
        Add_NewX_Accum = 1; #40 Add_NewX_Accum = 0;
        
        // Wait and observe result (Should be 6)
        #100 $display("Final Result M1: %d", result);
        $stop; 
    end
endmodule