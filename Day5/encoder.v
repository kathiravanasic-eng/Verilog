//Design

module encoder_8x3(input i0, i1, i2, i3, i4, i5, i6, i7, 
                   output x, y, z);

assign x = i4 | i5 | i6 | i7;
assign y = i2 | i3 | i6 | i7;
assign z = i1 | i3 | i5 | i7;

endmodule

//Testbench
module tb_encoder_8x3;

reg i0, i1, i2, i3, i4, i5, i6, i7;
wire x, y, z;

encoder_8x3 uut(i0, i1, i2, i3, i4, i5, i6, i7, x, y, z);

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, tb_encoder_8x3);
$monitor("Time=%0t | i0=%b, i1=%b, i2=%b, i3=%b, i4=%b, i5=%b, i6=%b, i7=%b | x=%b, y=%b, z=%b",$time,i0, i1, i2, i3, i4, i5, i6, i7, x, y, z);

i7=0; i6=0; i5=0; i4=0; i3=0; i2=0; i1=0; i0=1; #10;
i7=0; i6=0; i5=0; i4=0; i3=0; i2=0; i1=1; i0=0; #10;
i7=0; i6=0; i5=0; i4=0; i3=0; i2=1; i1=0; i0=0; #10;
i7=0; i6=0; i5=0; i4=0; i3=1; i2=0; i1=0; i0=0; #10;
i7=0; i6=0; i5=0; i4=1; i3=0; i2=0; i1=0; i0=0; #10;
i7=0; i6=0; i5=1; i4=0; i3=0; i2=0; i1=0; i0=0; #10;
i7=0; i6=1; i5=0; i4=0; i3=0; i2=0; i1=0; i0=0; #10;
i7=1; i6=0; i5=0; i4=0; i3=0; i2=0; i1=0; i0=0; #10;

$finish;

end
endmodule
