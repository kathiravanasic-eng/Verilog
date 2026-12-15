//Design
module mux_2x1(input i0, i1, s0, output y);

assign y = (~s0 & i0) | (s0 & i1);

endmodule




module mux_4x1(input i0, i1, i2, i3, s0, s1, output y);

wire w1, w2;

mux_2x1 m1(.i0(i0), .i1(i1), .s0(s0), .y(w1));
mux_2x1 m2(.i0(i2), .i1(i3), .s0(s0), .y(w2));
mux_2x1 m3(.i0(w1), .i1(w2), .s0(s1), .y(y));

endmodule



//Testbench
module mux_4x1_tb;

reg i0, i1, i2, i3, s0, s1;
wire y;

mux_4x1 uut(.i0(i0), .i1(i1), .i2(i2), .i3(i3), .s0(s0), .s1(s1), .y(y));

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, mux_4x1_tb);
$monitor("Time=%0t | i0=%b i1=%b i2=%b i3=%b s0=%b s1=%b | y0=%b",$time, i0, i1, i2, i3, s0, s1, y);


i0=0; i1=0; i2=0; i3=0; s0=0; s1=0; #10;
i0=0; i1=0; i2=0; i3=0; s0=0; s1=1; #10;
i0=0; i1=0; i2=0; i3=0; s0=1; s1=0; #10;
i0=0; i1=0; i2=0; i3=0; s0=1; s1=1; #10;

$finish;

end
endmodule
