//Design
module decimal_to_bcd_encoder(
    input  i0, i1, i2, i3, i4, i5, i6, i7, i8, i9,
    output a, b, c, d
);

assign {a, b, c, d} = { i8 | i9,
                        i4 | i5 | i6 | i7,
                        i2 | i3 | i6 | i7,
                        i1 | i3 | i5 | i7 | i9 };

endmodule



//Testbench
module tb_decimal_to_bcd_encoder;

reg i0, i1, i2, i3, i4, i5, i6, i7, i8, i9;
wire a, b, c, d;

decimal_to_bcd_encoder uut (i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, a, b, c, d);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_decimal_to_bcd_encoder);
    $monitor("Time=%0t | In(i9..i0)=%b | BCD(abcd)=%b",
             $time, {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0}, {a, b, c, d});

    
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000000001; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000000010; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000000100; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000001000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000010000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0000100000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0001000000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0010000000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b0100000000; #10; 
    {i9, i8, i7, i6, i5, i4, i3, i2, i1, i0} = 10'b1000000000; #10; 

    $finish;
end

endmodule
