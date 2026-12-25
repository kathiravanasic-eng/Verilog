//Design

module fulladder_using_decoder (
    input  a,
    b,
    cin,
    output sum,
    cout
);

  wire w1, w2, w3, w4, w5, w6, w7;

  assign {w1, w2, w3, w4, w5, w6, w7} = {
    ~a & ~b & cin,
    ~a & b & ~cin,
    ~a & b & cin,
    a & ~b & ~cin,
    a & ~b & cin,
    a & b & ~cin,
    a & b & cin
  };
  assign sum = w1 | w2 | w4 | w7;
  assign cout = w3 | w5 | w6 | w7;

endmodule


//Testbench

module tb_fulladder_using_decoder;

  reg a, b, cin;
  wire sum, cout;

  fulladder_using_decoder uut (
      .a(a),
      .b(b),
      .cin(cin),
      .cout(cout),
      .sum(sum)
      
  );

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_fulladder_using_decoder);
    $monitor("Time = %0t | A%b%b%b | B%b%b", $time, a, b, cin, sum, cout);

    a = 0; b = 0; cin = 1; #10;
    a = 0; b = 1; cin = 0; #10;
    a = 0; b = 1; cin = 1; #10;
    a = 1; b = 0; cin = 0; #10;
    a = 1; b = 0; cin = 1; #10;
    a = 1; b = 1; cin = 0; #10;
    a = 1; b = 1; cin = 1; #10;
    a = 0; b = 0; cin = 0; #10;

    $finish;
  end
endmodule

