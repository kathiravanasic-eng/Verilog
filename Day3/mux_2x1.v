// Design
module mux_2x1(input i0, i1, s, 
               output y);
  
  assign y = (~s & i0) | (s & i1);
  
endmodule



//Testbench
module tb_mux_2x1;
  reg i0, i1, s;
  wire y;
  
  mux_2x1 uut(i0, i1, s, y);
  
  initial begin
    
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_mux_2x1);
    $monitor("Time=%0t | i0=%b, i1=%b, s=%b | y=%b",$time, i0, i1, s, y);
    
    i0=0; i1=0; s=0; #5;
    i0=0; i1=0; s=1; #5;
    i0=0; i1=1; s=0; #5;
    i0=0; i1=1; s=1; #5;
    i0=1; i1=0; s=0; #5;
    i0=1; i1=0; s=1; #5;
    i0=1; i1=1; s=0; #5;
    i0=1; i1=1; s=1; #5;
    
    
    $finish;
  end
endmodule
    
