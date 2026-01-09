module adder_tb;
    reg  [3:0] a, b;
    wire [4:0] sum;

    adder dut (.a(a), .b(b), .sum(sum));

    // ✅ Correct VCD dump block
    initial begin
        $dumpfile("adder.vcd");
        $dumpvars(0, adder_tb);
    end

    initial begin
        $monitor("a=%d b=%d sum=%d", a, b, sum);
        a = 3; b = 4; #5;
        a = 5; b = 6; #5;
        a = 7; b = 8; #5;
        #5 $finish;
    end
endmodule
