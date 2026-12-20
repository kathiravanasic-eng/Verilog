//Design
`timescale 1ns / 1ps

module sr_latch (
    input  wire s,
    input  wire r,
    output reg  q,
    output reg  q_bar
);

    always @(*) begin
        case ({s, r})
            2'b00: ;
            2'b01: begin
                q     = 1'b0;
                q_bar = 1'b1;
            end
            2'b10: begin
                q     = 1'b1;
                q_bar = 1'b0;
            end
            2'b11: begin
                q     = 1'bx;
                q_bar = 1'bx;
            end
        endcase
    end

endmodule



  
  //Testbench
  
`timescale 1ns / 1ps

module tb_sr_latch;

   
    reg  s;
    reg  r;
    wire q;
    wire q_bar;

   
    sr_latch uut (
        .s     (s),
        .r     (r),
        .q     (q),
        .q_bar (q_bar)
    );

    initial begin
        
        $dumpfile("sr_latch.vcd");
        $dumpvars(0, tb_sr_latch);
        $monitor("%8t | %b %b | %b   %b", $time, s, r, q, q_bar);

        s = 1'b0; r = 1'b0; #10;
        s = 1'b0; r = 1'b1; #10;     
        s = 1'b1; r = 1'b0; #10;
        s = 1'b1; r = 1'b1; #10;
        $finish;
    end

endmodule
      
       
       

        

       
        

        
       


endmodule
