//Design

module d_latch (
    input      d,
    input      en,
    output reg q,
    output reg q_bar
);

    always @(*) begin
        if (en) begin
            q     = d;
            q_bar = ~d;
        end
    end

endmodule

//Testbench
module tb_d_latch;
    reg  d, en;
    wire q, q_bar;

    d_latch uut (
        .d(d),
        .en(en),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_d_latch);
        $monitor("Time=%0t | en=%b d=%b | q=%b q_bar=%b", $time, en, d, q, q_bar);

        en = 0; d = 0; #10;
        en = 1; d = 0; #10;
        d  = 1;        #10;
        en = 0;        #10;
        d  = 0;        #10;
        en = 1;        #10;

        $finish;
    end
endmodule
