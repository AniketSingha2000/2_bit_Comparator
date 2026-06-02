// Enter testbench code

module comparator_2bit_tb;

reg [1:0] a,b;
wire gt, eq, lt;

// Instantiate DUT
comparator_2bit dut(
    .a(a),
    .b(b),
    .gt(gt),
    .eq(eq),
    .lt(lt)
);

initial begin

    // For waveform

    a = 2'b00; b = 2'b00; #10;
    a = 2'b00; b = 2'b01; #10;
    a = 2'b00; b = 2'b10; #10;
    a = 2'b00; b = 2'b11; #10;

    a = 2'b01; b = 2'b00; #10;
    a = 2'b01; b = 2'b01; #10;
    a = 2'b01; b = 2'b10; #10;
    a = 2'b01; b = 2'b11; #10;

    a = 2'b10; b = 2'b00; #10;
    a = 2'b10; b = 2'b01; #10;
    a = 2'b10; b = 2'b10; #10;
    a = 2'b10; b = 2'b11; #10;

    a = 2'b11; b = 2'b00; #10;
    a = 2'b11; b = 2'b01; #10;
    a = 2'b11; b = 2'b10; #10;
    a = 2'b11; b = 2'b11; #10;

    $finish;

end

initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, comparator_2bit_tb);
end
endmodule