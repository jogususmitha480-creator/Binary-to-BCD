`timescale 1ns/1ps

module binary_to_bcd_tb;

    reg  [7:0] binary;
    wire [11:0] bcd;

    binary_to_bcd uut (
        .binary(binary),
        .bcd(bcd)
    );

    initial begin

        $display("==============================================");
        $display("       Binary-to-BCD Converter Simulation");
        $display("==============================================");
        $display("Time\tBinary\t\tBCD");
        $display("----------------------------------------------");

        binary = 8'b00000000;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        binary = 8'b00001001;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        binary = 8'b00010010;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        binary = 8'b01100100;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        binary = 8'b11001000;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        binary = 8'b11111111;
        #10;
        $display("%0t\t%b\t%04b_%04b_%04b",
                 $time, binary, bcd[11:8], bcd[7:4], bcd[3:0]);

        $display("----------------------------------------------");
        $display("Simulation completed successfully.");
        $display("==============================================");

        $finish;
    end

endmodule