
module Instruction_Memory(
    input  wire [31:0] Addr,
    output reg  [31:0] Out
);

always @(*) begin
    case (Addr[6:2])
        5'd0:  Out = 32'h83FFF800;
        5'd1:  Out = 32'h83FFF800;
        5'd2:  Out = 32'h83FFF800;
        5'd3:  Out = 32'h83FFF800;
        5'd4:  Out = 32'h83FFF800;
        5'd5:  Out = 32'h83FFF800;
        5'd6:  Out = 32'h83FFF800;
        5'd7:  Out = 32'h83FFF800;
        5'd8:  Out = 32'h83FFF800;
        5'd9:  Out = 32'h83FFF800;
        5'd10: Out = 32'h83FFF800;
        5'd11: Out = 32'h83FFF800;
        5'd12: Out = 32'h83FFF800;
        5'd13: Out = 32'h83FFF800;
        5'd14: Out = 32'h83FFF800;
        5'd15: Out = 32'h83FFF800;
        5'd16: Out = 32'h83FFF800;
        5'd17: Out = 32'h83FFF800;
        5'd18: Out = 32'h83FFF800;
        5'd19: Out = 32'h83FFF800;
        5'd20: Out = 32'h83FFF800;
        5'd21: Out = 32'h83FFF800;
        5'd22: Out = 32'h83FFF800;
        5'd23: Out = 32'h83FFF800;
        5'd24: Out = 32'h83FFF800;
        5'd25: Out = 32'h83FFF800;
        5'd26: Out = 32'h83FFF800;
        5'd27: Out = 32'h83FFF800;
        5'd28: Out = 32'h83FFF800;
        5'd29: Out = 32'h83FFF800;
        5'd30: Out = 32'h83FFF800;
        5'd31: Out = 32'h83FFF800;
        default: Out = 32'h83FFF800;
    endcase
end

endmodule
