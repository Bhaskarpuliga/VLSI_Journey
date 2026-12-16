module BCD_adder_tb;
reg [3:0] a_bcd, b_bcd;
reg cin;
wire [3:0] sum_bcd;
wire cout_bcd;
integer a, b, c, expected;
BCD_adder dut(a_bcd, b_bcd, cin, sum_bcd, cout_bcd);
initial begin
  for (a = 0; a < 10; a = a + 1)
    for (b = 0; b < 10; b = b + 1)
      for (c = 0; c < 2; c = c + 1) begin
        a_bcd = a;
        b_bcd = b;
        cin = c;
        expected = a + b + c;
        #1;
        if (sum_bcd !== (expected % 10) ||
            cout_bcd !== (expected >= 10))
          $fatal(1, "BCD_adder failed for a=%0d b=%0d cin=%0d",
                 a, b, c);
      end
  $display("PASS: BCD_adder");
  $finish;
end
endmodule
