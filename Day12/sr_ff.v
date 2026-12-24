//Design 
module sr_ff (
    input s, r, clk,
    output reg q, q_bar
);

    always @(posedge clk) begin
        if (s == 0 && r == 0) begin
            q <= q;
            q_bar <= q_bar;
        end else if (s == 0 && r == 1) begin
            q <= 1'b0;
            q_bar <= 1'b1;
        end else if (s == 1 && r == 0) begin
            q <= 1'b1;
            q_bar <= 1'b0;
        end else begin
            q <= 1'bx;
            q_bar <= 1'bx;
        end
    end

endmodule

//Testbench
module tb_sr_ff;
    reg s, r, clk;
    wire q, q_bar;

    sr_ff uut (
        .s(s),
        .r(r),
        .clk(clk),
        .q(q),
        .q_bar(q_bar)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, tb_sr_ff);
        $monitor("Time=%0t | s=%b r=%b | q=%b q_bar=%b", $time, s, r, q, q_bar);

        s = 0; r = 1; #10;
        s = 0; r = 0; #10;
        s = 1; r = 0; #10;
        s = 0; r = 0; #10;
        s = 1; r = 1; #10;

        $finish;
    end
endmodule
