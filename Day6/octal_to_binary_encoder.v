//Design
module octal_to_binary_encoder (
    input  [7:0] i, 
    output [2:0] y
);

    assign y = { i[4] | i[5] | i[6] | i[7], 
                 i[2] | i[3] | i[6] | i[7], 
                 i[1] | i[3] | i[5] | i[7] };

endmodule



//Testbench
module tb_octal_to_binary_encoder;

    
    reg  [7:0] i;

    
    wire [2:0] y;

    integer k;

    
    octal_to_binary_encoder uut (
        .i(i),
        .y(y)
    );

    initial begin
       
$dumpfile("dump.vcd");
$dumpfile(0, tb_octal_to_binary_encoder);
$monitor("Time = %0t | i%b | y%b",$time, i, y);
       
        
        i = 8'b00000000;
        #10;

       
        for (k = 0; k < 8; k = k + 1) begin
            i = 8'b00000001 << k;
            #10;
        end

        #10;
        $finish;
    end

endmodule

