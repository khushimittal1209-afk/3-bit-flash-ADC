module priority_encoder(
    input  [6:0] thermo,
    output reg [2:0] binary
);

reg [6:0] clean;

always @(*) begin

    clean = thermo;

    // Simple bubble correction
    if(clean[2] && clean[0]) clean[1] = 1;
    if(clean[3] && clean[1]) clean[2] = 1;
    if(clean[4] && clean[2]) clean[3] = 1;
    if(clean[5] && clean[3]) clean[4] = 1;
    if(clean[6] && clean[4]) clean[5] = 1;

    case(clean)
        7'b0000000: binary = 3'b000;
        7'b0000001: binary = 3'b001;
        7'b0000011: binary = 3'b010;
        7'b0000111: binary = 3'b011;
        7'b0001111: binary = 3'b100;
        7'b0011111: binary = 3'b101;
        7'b0111111: binary = 3'b110;
        7'b1111111: binary = 3'b111;
        default:    binary = 3'b000;
    endcase

end

endmodule