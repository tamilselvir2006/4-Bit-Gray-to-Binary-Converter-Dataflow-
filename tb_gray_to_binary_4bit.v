`timescale 1ns/1ps

module tb_gray_to_binary_4bit;

    reg  [3:0] G;
    wire [3:0] B;
    integer i;

    gray_to_binary_4bit dut (
        .G(G),
        .B(B)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_gray_to_binary_4bit);

        $monitor("Time=%0t | Gray (G) = %b | Binary (B) = %b (%0d)",
                 $time, G, B, B);

        // Verify all 16 possible 4-bit input combinations
        for (i = 0; i < 16; i = i + 1) begin
            G = i[3:0];
            #10;
        end

        #10 $finish;
    end

endmodule
