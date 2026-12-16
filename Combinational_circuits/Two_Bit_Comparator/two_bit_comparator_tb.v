module two_bit_comparator_tb;
reg [1:0] a, b;
wire alb, agb, aeb;
integer i, j;
two_bit_comparator dut(a, b, alb, agb, aeb);
initial begin
  for (i = 0; i < 4; i = i + 1)
    for (j = 0; j < 4; j = j + 1) begin
      a = i;
      b = j;
      #1;
      if (alb !== (i < j) || agb !== (i > j) || aeb !== (i == j))
        $fatal(1, "two_bit_comparator failed for a=%0d b=%0d: alb=%b agb=%b aeb=%b",
               i, j, alb, agb, aeb);
    end
  $display("PASS: two_bit_comparator");
  $finish;
end
endmodule
