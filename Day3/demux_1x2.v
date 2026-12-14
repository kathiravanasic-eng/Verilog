//Design

module demux_1x2(input i, s, output y0, y1);
  assign y0 = ~s & i;
  assign y1 = s & i;
endmodule

//Testbench
module tb_demux_1x2;
  
  reg i, s;
  wire y0, y1;
  
  demux_1x2 uut (.i(i), .s(s), .y0(y0), .y1(y1));
  
  initial begin
    
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_demux_1x2);
    $monitor("Time=%0t | A%b%b | B%b%B",$time, i, s, y0, y1);
    
    i=0; s=0; #10;
    i=1; s=1; #10;
    
    $finish;
  end
endmodule
    
