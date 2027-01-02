//Design
module jk_ff (
    input clk,
    input rst,
    input j,
    input k,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= ~q;
            endcase
        end
    end
endmodule

module d_ff_from_jk (
    input clk,
    input rst,
    input d,
    output q,
    output q_bar
);
    wire k_in;
    assign k_in = ~d;

    jk_ff u1 (
        .clk(clk),
        .rst(rst),
        .j(d),
        .k(k_in),
        .q(q),
        .q_bar(q_bar)
    );
endmodule

//Testbench
module tb_d_ff_from_jk;
    reg clk;
    reg rst;
    reg d;
    wire q;
    wire q_bar;

    d_ff_from_jk dut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        $monitor("Time=%0t | rst=%b | d=%b | q=%b | q_bar=%b", $time, rst, d, q, q_bar);
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_d_ff_from_jk);
        rst = 1;
        d = 0;
        #10;
        rst = 0;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        d = 1;
        #10;
        rst = 1;
        #10;
        rst = 0;
        d = 0;
        #10;
        $finish;
    end
endmodule
