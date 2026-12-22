//Design 
module jk_latch (
    input en,
    input rst,
    input j,
    input k,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;

    always @(en or rst or j or k) begin
        if (rst) begin
            q <= 1'b0;
        end else if (en) begin
            case ({j, k})
                2'b00: q <= q;
                2'b01: q <= 1'b0;
                2'b10: q <= 1'b1;
                2'b11: q <= ~q;
            endcase
        end
    end
endmodule

//Testbench
module tb_jk_latch;
    reg en;
    reg rst;
    reg j;
    reg k;
    wire q;
    wire q_bar;

    jk_latch uut (
        .en(en),
        .rst(rst),
        .j(j),
        .k(k),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        $monitor("Time=%0t rst=%b en=%b j=%b k=%b q=%b q_bar=%b", $time, rst, en, j, k, q, q_bar);
        rst = 0; en = 0; j = 0; k = 0;
        #5 rst = 1;
        #10 rst = 0; en = 1;
        #10 j = 1; k = 0;
        #10 j = 0; k = 0;
        #10 j = 0; k = 1;
        #10 j = 1; k = 1;
        #10 en = 0; j = 0; k = 1;
        #10 en = 1;
        #10 j = 1; k = 1;
        #10 $finish;
    end
endmodule
