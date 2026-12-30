//Design
module d_ff (
    input clk,
    input rst,
    input d,
    output reg q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

module jk_using_dff (
    input clk,
    input rst,
    input j,
    input k,
    output q
);
    wire d;
    assign d = (j & ~q) | (~k & q);

    d_ff uut_dff (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );
endmodule


//Testbench
  module tb_jk_using_dff;
    reg clk;
    reg rst;
    reg j;
    reg k;
    wire q;

    jk_using_dff uut (
        .clk(clk),
        .rst(rst),
        .j(j),
        .k(k),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1;
        j = 0;
        k = 0;
        #10 rst = 0;
        #10 j = 0; k = 0;
        #10 j = 0; k = 1;
        #10 j = 1; k = 0;
        #10 j = 1; k = 1;
        #10 j = 1; k = 1;
        #10 j = 0; k = 0;
        #10 $finish;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_jk_using_dff);
        $monitor("time=%0t rst=%b j=%b k=%b q=%b", $time, rst, j, k, q);
    end
endmodule
