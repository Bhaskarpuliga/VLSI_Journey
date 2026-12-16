module full_subtractor_tb;
reg a, b, bin;
wire differ, borrow;
integer i;
full_subtractor dut(a, b, bin, differ, borrow);
initial begin
  for (i = 0; i < 8; i = i + 1) begin
    {a, b, bin} = i;
    #1;
    if (differ !== (a ^ b ^ bin) ||
        borrow !== (((~a) & b) | ((~(a ^ b)) & bin)))
      $fatal(1, "full_subtractor failed for a=%b b=%b bin=%b", a, b, bin);
  end
  $display("PASS: full_subtractor");
  $finish;
end
endmodule
