module accumulator_top (
    // External Inputs (Controlled by the testbench)
    input wire clka,
    input wire clkb,
    input wire Restart,
    input wire Add_NewX_NewY,
    input wire Add_NewX_Accum,
    input wire [3:0] newX_data,
    input wire [3:0] newY_data,

    // External Output (The final sum)
    output wire [3:0] finale
);

    // Internal "HDMI" Wires - these carry control signals from FSM to Datapath
    wire w_ToLoadX, w_ToLoadY, w_ToLoadTemp, w_AccumCtrl;

    // 1. Connect the FSM (The Brain)
    // It decides WHEN to move data based on your "Add" buttons
    accumulator_fsm FSM_UNIT (
        .clka(clka),
        .Restart(Restart),
        .Add_NewX_NewY(Add_NewX_NewY),
        .Add_NewX_Accum(Add_NewX_Accum),
        
        .To_LoadX(w_ToLoadX),
        .To_LoadY(w_ToLoadY),
        .To_LoadTemp(w_ToLoadTemp),
        .AccumControl(w_AccumCtrl)
    );

    // 2. Connect the Datapath (The Brawn)
    // It performs the actual math and stores the numbers in registers
    accumulator_datapath DP_UNIT (
        .clka(clka),
        .clkb(clkb),
        .Restart(Restart),   // <--- FIXED: Now the registers can be cleared to 0
        .newX_data(newX_data),
        .newY_data(newY_data),
        
        .To_LoadX(w_ToLoadX),
        .To_LoadY(w_ToLoadY),
        .To_LoadTemp(w_ToLoadTemp),
        .AccumControl(w_AccumCtrl),
        
        .finale(finale)
    );

endmodule