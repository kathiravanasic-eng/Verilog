//Design

module sr_latch(input s, r, output reg q, q_bar);

    always @(*) begin
        case ({s, r})
            2'b00: begin
                q     = 1'bx;
                q_bar = 1'bx;
            end
            2'b01: begin
                q     = 1'b1;
                q_bar = 1'b0;
            end
            2'b10: begin
                q     = 1'b0;
                q_bar = 1'b1;
            end
            2'b11:;
            
          
         endcase
    end

endmodule


//Testbench
module tb_sr_latch;
reg s, r;
wire q, q_bar;

sr_latch uut(.s(s), .r(r), .q(q), .q_bar(q_bar));

initial begin

$dumpfile("dump.vcd");
$dumpvars(0, tb_sr_latch);
$monitor("Time=%0t | s=%b r=%b | q=%b q_bar=%b",$time, s, r, q, q_bar);

s = 0; r = 0; #10;
s = 0; r = 1; #10;
s = 1; r = 0; #10;
s = 1; r = 1; #10;
$finish;
end

endmodule

