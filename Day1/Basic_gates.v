//Design
module basic_gates (
    input a,
    input b,
    output y_and,
    output y_or,
    output y_not,
    output y_nand,
    output y_nor,
    output y_xor,
    output y_xnor,
    output y_buf
);

    and  g1 (y_and, a, b);
    or   g2 (y_or, a, b);
    not  g3 (y_not, a);
    nand g4 (y_nand, a, b);
    nor  g5 (y_nor, a, b);
    xor  g6 (y_xor, a, b);
    xnor g7 (y_xnor, a, b);
    buf  g8 (y_buf, a);

endmodule


//Test bench

                                                                                                                                                                          
 module tb_basic_gates;
 
      reg a;
      reg b;
      wire y_and;
      wire y_or;
      wire y_not;
      wire y_nand;
      wire y_nor;
     wire y_xor;
     wire y_xnor;
     wire y_buf;

     basic_gates uut (
           .a(a),
           .b(b),
           .y_and(y_and),
           .y_or(y_or),
           .y_not(y_not),
           .y_nand(y_nand),
           .y_nor(y_nor),
           .y_xor(y_xor),
           .y_xnor(y_xnor),
           .y_buf(y_buf)
       );

      initial begin
           $dumpfile("dump.vcd");
           $dumpvars(0,tb_basic_gates);
           $monitor("Time=%0t | a=%b b=%b | AND=%b OR=%b NOT=%b NAND=%b NOR=%b XOR=%b XNOR=%b BUF=%b",
                    $time, a, b, y_and, y_or, y_not, y_nand, y_nor, y_xor, y_xnor, y_buf);

           a = 0; b = 0; #10;
           a = 0; b = 1; #10;
           a = 1; b = 0; #10;
           a = 1; b = 1; #10;

         $finish;
     end
 endmodule
                                                                                     
