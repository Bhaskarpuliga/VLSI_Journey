module ripple_carry_adder_tb;
reg [3:0] a_rca, b_rca;
reg cin;
wire [3:0] sum_rca;
wire cout_rca;
integer a, b, c, expected;
ripple_carry_adder dut(a_rca, b_rca, cin, sum_rca, cout_rca);
initial begin
  for (a = 0; a < 16; a = a + 1)
    for (b = 0; b < 16; b = b + 1)
      for (c = 0; c < 2; c = c + 1) begin
        a_rca = a;
        b_rca = b;
        cin = c;
        expected = a + b + c;
        #1;
        if (sum_rca !== expected[3:0] || cout_rca !== expected[4])
          $fatal(1, "ripple_carry_adder failed for a=%0d b=%0d cin=%0d",
                 a, b, c);
      end
  $display("PASS: ripple_carry_adder");
  $finish;
end
endmodule
