//Design

module dmux_1x4(input e, s0, s1, i, output y0, y1, y2, y3);

assign y0 = e & ~s0 & ~s1 & i;
assign y1 = e & ~s0 & s1 & i;
assign y2 = e & s0 & ~s1 & i;
assign y3 = e & s0 & s1 & i;

endmodule



//Testbench

module dmux_1x4_tb;
reg e, s0, s1, i;
wire y0, y1, y2, y3;

dmux_1x4 uut (
    .e(e), 
    .i(i),
    .s0(s0),
    .s1(s1),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3)
);

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, dmux_1x4_tb);
$monitor("Time=%0t | A=%b%b%b%b | B=%b%b%b%b",$time, e, i, s0, s1, y0, y1, y2, y3);

e=0; i=1; s0=0; s1=0; #10;
e=0; i=1; s0=0; s1=1; #10;
e=0; i=1; s0=1; s1=0; #10;
e=1; i=1; s0=1; s1=1; #10;

$finish;

end 
endmodule
