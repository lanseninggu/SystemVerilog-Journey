module dff (
    input  logic clk,
    input  logic rst_n,
    input  logic d,
    output logic q
);

    // 这是一个时序逻辑块
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q <= 1'b0;
        end else begin
            q <= d;
        end
    end

    // 这是一个组合逻辑块
    // always_comb begin
    //     q = d; // 直接将输入d赋值给输出q 
endmodule