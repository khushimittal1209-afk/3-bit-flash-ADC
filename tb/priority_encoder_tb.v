`timescale 1ns/1ps

module priority_encoder_tb;

reg  [6:0] thermo;
wire [2:0] binary;

priority_encoder dut(
    .thermo(thermo),
    .binary(binary)
);

initial begin

    $display("Thermometer      Binary");

    thermo = 7'b0000000; #10;
    thermo = 7'b0000001; #10;
    thermo = 7'b0000011; #10;
    thermo = 7'b0000111; #10;
    thermo = 7'b0001111; #10;
    thermo = 7'b0011111; #10;
    thermo = 7'b0111111; #10;
    thermo = 7'b1111111; #10;
    thermo = 7'b0011011; #10;
thermo = 7'b0111101; #10;
thermo = 7'b1110111; #10;

    $finish;

end

initial begin
    $monitor("%b ---> %b", thermo, binary);
end

endmodule