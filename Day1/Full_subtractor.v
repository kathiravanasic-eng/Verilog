//Design
module half_subtractor (
    input a,
    input b,
    output diff,
    output borrow
);
    wire a_bar;

    xor g1 (diff, a, b);
    not g2 (a_bar, a);
    and g3 (borrow, a_bar, b);
endmodule

module full_subtractor (
    input a,
    input b,
    input bin,
    output diff,
    output bout
);
    wire d1, b1, b2;

    half_subtractor hs1 (
        .a(a),
        .b(b),
        .diff(d1),
        .borrow(b1)
    );

    half_subtractor hs2 (
        .a(d1),
        .b(bin),
        .diff(diff),
        .borrow(b2)
    );

    or g1 (bout, b1, b2);
endmodule




//Testbench
module full_subtractor_tb;
    reg a, b, bin;
    wire diff, bout;

    full_subtractor uut (
        .a(a),
        .b(b),
        .bin(bin),
        .diff(diff),
        .bout(bout)
    );

    initial begin
        $dumpfile("full_subtractor.vcd");
      $dumpvars(0, tb_full_subtractor);
      $monitor("Time=%0t | a=%b b=%b bin=%b | diff=%b bout=%b", $time, a, b, bin, diff, bout);
        a = 0; b = 0; bin = 0; #10;
        a = 0; b = 0; bin = 1; #10;
        a = 0; b = 1; bin = 0; #10;
        a = 0; b = 1; bin = 1; #10;
        a = 1; b = 0; bin = 0; #10;
        a = 1; b = 0; bin = 1; #10;
        a = 1; b = 1; bin = 0; #10;
        a = 1; b = 1; bin = 1; #10;
        $finish;
    end
endmodule
