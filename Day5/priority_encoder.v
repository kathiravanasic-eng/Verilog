//Design
module priority_encoder(input i0, i1, i2, i3, 
                        output y0, y1);

assign {y0, y1} = {i2 | i3, i1 & ~i2 | i3};

endmodule




//Testbench
module tb_priority_encoder;

reg i0, i1, i2, i3;
wire y0, y1;

priority_encoder uut (i0, i1, i2, i3, y0, y1);

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, tb_priority_encoder);
$monitor("Time=%0t | A%b%b%b%b | B%b%b ",$time,i0, i1, i2, i3, y0, y1);

i3=0; i2=0; i1=0; i0=0; #10;
i3=0; i2=0; i1=0; i0=1; #10;
i3=0; i2=0; i1=1; i0=0; #10;
i3=0; i2=1; i1=0; i0=0; #10;
i3=1; i2=0; i1=0; i0=0; #10;

$finish;
end 
endmodule
