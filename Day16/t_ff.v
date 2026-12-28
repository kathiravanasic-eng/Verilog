//Design
module t_ff(input t, clk, rst, output reg q, output q_bar);

always @(posedge clk) begin
if(rst)
q <= 1'b0;

else if(t)
q <= ~q;

else
q <= q;
end

assign q_bar = ~q;

endmodule


//Testbench
module tb_t_ff;

reg t, clk, rst;
wire q, q_bar;

t_ff uut (.t(t), .clk(clk), .rst(rst), .q(q), .q_bar(q_bar));

always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_t_ff);
    $monitor("Time = %0t | t=%b clk=%b rst=%b | q=%b q_bar=%b", $time, t, clk, rst, q, q_bar);

    
    clk = 0;
    rst = 1; t = 0; #10;

   
    rst = 0; t = 0; #10;

    
    rst = 0; t = 1; #20;

    
    rst = 1; t = 1; #10;

    $finish;
end
endmodule
