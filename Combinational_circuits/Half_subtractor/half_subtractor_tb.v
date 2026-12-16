module half_subtractor_tb;
reg a, b;
wire diff, borrow;
integer i;
half_subtractor dut(a, b, diff, borrow);
initial begin
  for (i = 0; i < 4; i = i + 1) begin
    {a, b} = i;
    #1;
    if (diff !== (a ^ b) || borrow !== ((~a) & b))
      $fatal(1, "half_subtractor failed for a=%b b=%b", a, b);
  end
  $display("PASS: half_subtractor");
  $finish;
end
endmodule
