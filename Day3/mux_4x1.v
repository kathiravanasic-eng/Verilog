//Design
module mux_4x1(input i0, i1, i2, i3, s0, s1, 
               output y);
  
  assign y = (~s0 & ~s1 & i0) | (~s0 & s1 & i1) | (s0 & ~s1 & i2) | (s0 & s1 & i3);
  
endmodule


//Testbench
module tb_mux_4x1;
  reg i0, i1, i2, i3, s0, s1;
  wire y;
  
  mux_4x1 uut(i0, i1, i2, i3, s0, s1, y);
  
  initial begin
    
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_mux_4x1);
    $monitor("Time=%0t | i0=%b, i1=%b, i2=%b, i3=%b, s0=%b, s1=%b | y=%b",$time, i0, i1, i2, i3, s0, s1, y);
    
   i0=0; i1=0; i2=1; i3=0; s0=0; s1=0; #10;  
   i0=1; i1=0; i2=0; i3=1; s0=0; s1=1; #10; 
   i0=0; i1=1; i2=0; i3=0; s0=1; s1=0; #10;
   i0=0; i1=0; i2=0; i3=1; s0=1; s1=1; #10; 
   
    $finish;
  end
endmodule
    
