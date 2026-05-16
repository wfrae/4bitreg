module cascading (
    input clk,          // 27 MHz clock from Tang Nano
    input rst_n,        // Reset button (usually active low on Tang Nano)
    output reg [3:0] led_out // Control 4 onboard LEDs
);

// Declare the counter register (24 bits is perfect for 2,700,000)
reg [23:0] counter;

// 1. Clock Divider / Counter Block
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        counter <= 24'b0;
    end else if (counter >= 24'd2700000 - 1) begin
        counter <= 24'b0; // Reset counter after 0.1s
    end else begin
        counter <= counter + 1'b1;
    end
end

// 2. LED Shifting / Cascading Block
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        led_out <= 4'b0001; // Start with just the first LED on
    end else if (counter == 24'b0) begin
        // Every 0.1 seconds, rotate the bits to the left
        // This shifts bit 2 to 3, 1 to 2, 0 to 1, and wraps bit 3 around to 0
        led_out <= {led_out[2:0], led_out[3]}; 
    end
    // If counter is not 0, led_out simply holds its current state automatically
end

endmodule