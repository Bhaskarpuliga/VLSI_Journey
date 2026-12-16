module half_adder_tb;
reg a, b;
wire sum, carry;
integer i;
half_adder dut(a, b, sum, carry);
initial begin
  for (i = 0; i < 4; i = i + 1) begin
    {a, b} = i;
    #1;
    if (sum !== (a ^ b) || carry !== (a & b))
      $fatal(1, "half_adder failed for a=%b b=%b", a, b);
  end
  $display("PASS: half_adder");
  $finish;
end
endmodule
