module reg4bit (
    input clk,
    input wire rst_n,
    input wire load,
    input [3:0] d,
    output [3:0] led
);
    reg [3:0] q;


    always @(posedge clk or negedge rst_n) begin
      if (!rst_n)
        q <= 4'b0000;
      else if (load)
        q <= d;

    end

    assign led = q;

endmodule