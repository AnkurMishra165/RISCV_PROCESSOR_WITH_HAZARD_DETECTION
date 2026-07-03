
module Data_memory(
    input  wire        clk,
    input  wire [31:0] WD,
    input  wire [31:0] Addr,
    input  wire        RW,
    input  wire        OE,
    output wire [31:0] RD
);

    reg [31:0] mem [0:1023];

    assign RD = (OE == 1'b1) ? mem[Addr[11:2]] : 32'd0;

    always @(posedge clk) begin
        if (RW == 1'b1) begin
            mem[Addr[11:2]] <= WD;
        end
    end

endmodule
