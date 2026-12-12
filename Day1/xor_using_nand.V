//Design
module xor_using_nand (input a, b,output y);
  
    wire w1, w2, w3;

    nand #(2) g1 (w1, a, b);
    nand #(2) g2 (w2, a, w1);
    nand #(2) g3 (w3, b, w1);
    nand #(2) g4 (y, w2, w3);
endmodule

//Testbench
module tb_xor_using_nand;
    reg a, b;
    wire y;

    xor_using_nand uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("xor_using_nand.vcd");
        $dumpvars(0,tb_xor_using_nand);
        $monitor("Time=%0t | a=%b b=%b | y=%b", $time, a, b, y);
        a = 0; b = 0; #20;
        a = 0; b = 1; #20;
        a = 1; b = 0; #20;
        a = 1; b = 1; #20;
        $finish;
    end
endmodule
