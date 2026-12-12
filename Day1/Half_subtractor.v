// Design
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

//Testbench
module half_subtractor_tb;
    reg a, b;
    wire diff, borrow;

    half_subtractor uut (
        .a(a),
        .b(b),
        .diff(diff),
        .borrow(borrow)
    );

    initial begin
        $dumpfile("half_subtractor.vcd");
        $dumpvars(0, half_subtractor_tb);
        $monitor("Time=%0t | a=%b b=%b | diff=%b borrow=%b",$time, a, b, diff, borrow);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;
        $finish;
    end
endmodule
