module top (
    input wire clka, clkb,
    input wire Restart, Start_Pipeline,
    input wire [3:0] new_Vdata, new_Wdata, new_Xdata, new_Ydata,
    output wire [5:0] M1_out, M2_out, M3_out
);
    wire ToLoad_V, ToLoad_W, ToLoad_X, ToLoad_Y;
    wire ToLoad_R1, ToLoad_R2, ToLoad_Temp;
    wire Pipeline_Full;

    fsm FSM_UNIT (
        .clka(clka), .clkb(clkb),
        .Restart(Restart), .Start_Pipeline(Start_Pipeline),
        .ToLoad_V(ToLoad_V), .ToLoad_W(ToLoad_W),
        .ToLoad_X(ToLoad_X), .ToLoad_Y(ToLoad_Y),
        .ToLoad_R1(ToLoad_R1), .ToLoad_R2(ToLoad_R2),
        .ToLoad_Temp(ToLoad_Temp),
        .Pipeline_Full(Pipeline_Full)
    );

    datapath DP_UNIT (
        .clka(clka), .clkb(clkb),
        .Restart(Restart),
        .new_Vdata(new_Vdata), .new_Wdata(new_Wdata),
        .new_Xdata(new_Xdata), .new_Ydata(new_Ydata),
        .ToLoad_V(ToLoad_V), .ToLoad_W(ToLoad_W),
        .ToLoad_X(ToLoad_X), .ToLoad_Y(ToLoad_Y),
        .ToLoad_R1(ToLoad_R1), .ToLoad_R2(ToLoad_R2),
        .ToLoad_Temp(ToLoad_Temp),
        .Pipeline_Full(Pipeline_Full),
        .M1_out(M1_out), .M2_out(M2_out), .M3_out(M3_out)
    );
endmodule
