//Design

module jk_ff (
    input wire j,
    input wire k,
    input wire clk,
    input wire rst,
    output reg q,
    output wire q_bar
);
    assign q_bar = ~q;

    always @(posedge clk) begin
        if (rst) begin
            q <= 1'b0;
        end else begin
            case ({j, k})
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= ~q;
                default: q <= q;
            endcase
        end
    end
endmodule

//Testbench
module tb_jk_ff;
    reg j;
    reg k;
    reg clk;
    reg rst;
    wire q;
    wire q_bar;

    jk_ff uut (
        .j(j),
        .k(k),
        .clk(clk),
        .rst(rst),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_jk_ff);
        $monitor("Time=%0t | rst=%b j=%b k=%b | q=%b q_bar=%b", $time, rst, j, k, q, q_bar);

        rst = 1'b1; j = 1'b0; k = 1'b0;
        #10;

        rst = 1'b0; j = 1'b1; k = 1'b0;
        #10;

        j = 1'b0; k = 1'b0;
        #10;

        j = 1'b0; k = 1'b1;
        #10;

        j = 1'b1; k = 1'b1;
        #10;

        j = 1'b1; k = 1'b1;
        #10;

        $finish;
    end
endmodule
