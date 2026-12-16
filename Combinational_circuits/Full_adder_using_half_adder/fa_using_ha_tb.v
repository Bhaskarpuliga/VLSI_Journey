module fa_using_ha_tb;
reg a_fa, b_fa, cin_fa;
wire sum_fa, carry_fa;
integer i;
fa_using_ha dut(a_fa, b_fa, cin_fa, sum_fa, carry_fa);
initial begin
  for (i = 0; i < 8; i = i + 1) begin
    {a_fa, b_fa, cin_fa} = i;
    #1;
    if ({carry_fa, sum_fa} !== (a_fa + b_fa + cin_fa))
      $fatal(1, "fa_using_ha failed for a=%b b=%b cin=%b",
             a_fa, b_fa, cin_fa);
  end
  $display("PASS: fa_using_ha");
  $finish;
end
endmodule
