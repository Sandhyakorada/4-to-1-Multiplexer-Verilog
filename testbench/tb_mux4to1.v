
module tb_mux4to1;

reg [3:0] I;
reg [1:0] S;
wire Y;

integer i, j;

mux4to1 dut (
    .I(I),
    .S(S),
    .Y(Y)
);

initial begin

    $dumpfile("simulation/mux4to1.vcd");
    $dumpvars(0, tb_mux4to1);

    for (i = 0; i < 16; i = i + 1) begin
        I = i;

        for (j = 0; j < 4; j = j + 1) begin
            S = j;
            #10;

            if (Y !== I[j])
                $display("FAIL: I=%b S=%b Y=%b", I, S, Y);
            else
                $display("PASS: I=%b S=%b Y=%b", I, S, Y);
        end
    end

    $display("Simulation completed!");
    $finish;

end

endmodule
