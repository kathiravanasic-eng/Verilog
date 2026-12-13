//Design
module full_adder_4bit(input a0, b0, a1, b1, a2, b2, a3, b3, cin_0,
                       output sum0, sum1, sum2, sum3, cout_4);

wire cin_1, cin_2, cin_3;

full_adder fa0(.a(a0), .b(b0), .cin(cin_0), .sum(sum0), .cout(cin_1));
full_adder fa1(.a(a1), .b(b1), .cin(cin_1), .sum(sum1), .cout(cin_2));
full_adder fa2(.a(a2), .b(b2), .cin(cin_2), .sum(sum2), .cout(cin_3));
full_adder fa3(.a(a3), .b(b3), .cin(cin_3), .sum(sum3), .cout(cout_4));

endmodule


module full_adder(input a, b, cin,
                  output sum, cout);

assign sum  = a ^ b ^ cin;
assign cout = (a & b) | (cin & (a ^ b));

endmodule

  //Testbench
  module tb_full_adder_4bit;

reg a0, b0, cin_0, a1, b1, a2, b2, a3, b3;
wire sum0, sum1, sum2, sum3, cout_4;


full_adder_4bit dut (
    .a0(a0), .b0(b0),
    .a1(a1), .b1(b1),
    .a2(a2), .b2(b2),
    .a3(a3), .b3(b3),
    .cin_0(cin_0),
    .sum0(sum0), .sum1(sum1), .sum2(sum2), .sum3(sum3),
    .cout_4(cout_4)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_full_adder_4bit);
    $monitor("Time=%0t | A=%b%b%b%b B=%b%b%b%b Cin=%b | Cout=%b Sum=%b%b%b%b",
             $time, a3, a2, a1, a0, b3, b2, b1, b0, cin_0, cout_4, sum3, sum2, sum1, sum0);

    
    {a3, a2, a1, a0} = 4'b0000; {b3, b2, b1, b0} = 4'b0000; cin_0 = 0; #10; 
    {a3, a2, a1, a0} = 4'b0001; {b3, b2, b1, b0} = 4'b0010; cin_0 = 0; #10; 
    {a3, a2, a1, a0} = 4'b0101; {b3, b2, b1, b0} = 4'b0011; cin_0 = 0; #10; 
    {a3, a2, a1, a0} = 4'b0111; {b3, b2, b1, b0} = 4'b0001; cin_0 = 1; #10; 
    {a3, a2, a1, a0} = 4'b1010; {b3, b2, b1, b0} = 4'b0101; cin_0 = 1; #10; 
    {a3, a2, a1, a0} = 4'b1111; {b3, b2, b1, b0} = 4'b1111; cin_0 = 1; #10; 

    $finish;
end

endmodule
