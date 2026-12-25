//design
module sr_ff(input s, r, clk, rst, output reg q, output q_bar);

always @(posedge clk or posedge rst) begin

if(rst) begin
q <= 1'b0;
end

else begin

case({s,r})
2'b00: q <= q;
2'b01: q <= 1'b0;
2'b10: q <= 1'b1;
2'b11: q <= 1'bx;

endcase
end
end

assign q_bar = ~q;

endmodule


//Testbench
module tb_sr_ff;

    reg s, r, clk, rst;
    wire q, q_bar;

    sr_ff uut (.s(s), .r(r), .clk(clk), .rst(rst), .q(q), .q_bar(q_bar));

    initial clk = 0;
    always #10 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_sr_ff);
        $monitor("Time = %0t | s=%b r=%b clk=%b rst=%b | q=%b q_bar=%b",
                 $time, s, r, clk, rst, q, q_bar);

        rst = 1; s = 0; r = 0; #20;
        rst = 0; s = 0; r = 0; #20;
        rst = 0; s = 0; r = 1; #20;
        rst = 0; s = 1; r = 0; #20;
        rst = 0; s = 1; r = 1; #20;

        $finish;
    end

endmodule


