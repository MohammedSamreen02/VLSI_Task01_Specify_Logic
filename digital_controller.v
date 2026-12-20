module digital_controller (
    input  wire a,
    input  wire b,
    input  wire en,
    input  wire rst,
    output reg  y
);

    always @(*) begin
        if (rst) begin
            y = 1'b0;          // Active-high reset forces output to 0
        end else if (en) begin
            y = a & b;         // 2-input AND logic when enabled
        end else begin
            y = 1'b0;          // Output stays 0 when disabled
        end
    end

endmodule