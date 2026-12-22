//Design 
module t_latch (
    input en,
    input rst,
    input t,
    output reg q,
    output q_bar
);
    assign q_bar = ~q;

    always @(en or rst or t) begin
        if (rst) begin
            q <= 1'b0;
        end else if (en) begin
            if (t) begin
                q <= ~q;
            end else begin
                q <= q;
            end
        end
    end
endmodule


//Testbench
module tb_t_latch;
    reg en;
    reg rst;
    reg t;
    wire q;
    wire q_bar;

    t_latch uut (
        .en(en),
        .rst(rst),
        .t(t),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        $monitor("Time=%0t rst=%b en=%b t=%b q=%b q_bar=%b", $time, rst, en, t, q, q_bar);
        rst = 0; en = 0; t = 0;
        #5 rst = 1;
        #10 rst = 0; en = 1;
        #10 t = 1;
        #10 t = 0;
        #10 t = 1;
        #10 en = 0; t = 0;
        #10 t = 1;
        #10 en = 1;
        #10 $finish;
    end
endmodule
