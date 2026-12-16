//Design
module decoder_3x8(input x, y, z, 
                   output d0, d1, d2, d3, d4, d5, d6, d7);

assign {d0, d1, d2, d3, d4, d5, d6, d7} = {~x & ~y & ~z, 
                                           ~x & ~y & z, 
                                           ~x & y & ~z, 
                                           ~x & y & z,
                                           x & ~y & ~z, 
                                           x & ~y & z,
                                           x & y & ~z, 
                                           x & y & z};
endmodule                                                            

//Testbench
module tb_decoder_3x8;

reg x, y, z;
wire d0, d1, d2, d3, d4, d5, d6, d7;

decoder_3x8 uut (x, y, z, d0, d1, d2, d3, d4, d5, d6, d7);

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, tb_decoder_3x8);
$monitor("Time=%0t | x=%b y=%b z=%b | d0=%b d1=%b d2=%b d3=%b d4=%b d5=%b d6=%b d7=%b",$time, x, y, z, d0, d1, d2, d3, d4, d5, d6, d7);

x=0; y=0; z=0; #10;
x=0; y=0; z=1; #10;
x=0; y=1; z=0; #10;
x=0; y=1; z=1; #10;
x=1; y=0; z=0; #10;
x=1; y=0; z=1; #10;
x=1; y=1; z=0; #10;
x=1; y=1; z=1; #10;

$finish;
end 
endmodule
