module full_adder_tb;
reg a, b, Cin;
wire sum, carry;
integer i;
full_adder dut(a, b, Cin, sum, carry);
initial begin
  for (i = 0; i < 8; i = i + 1) begin
    {a, b, Cin} = i;
    #1;
    if ({carry, sum} !== (a + b + Cin))
      $fatal(1, "full_adder failed for a=%b b=%b Cin=%b", a, b, Cin);
  end
  $display("PASS: full_adder");
  $finish;
end
endmodule
