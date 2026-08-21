module uart_top_system (
    input clk,
    input rst,
    input wr_en,
    input [7:0] data_in,
    output tx_out,
    output fifo_full,
    output fifo_empty,
    output tx_done
);

    wire [7:0] fifo_to_tx_data;
    wire tx_active;
    reg tx_start_reg;

    // Instantiate your FIFO Buffer module
    uart_fifo fifo_inst (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(tx_start_reg), // Read from FIFO when we trigger a transmit
        .buf_in(data_in),
        .buf_out(fifo_to_tx_data),
        .fifo_empty(fifo_empty),
        .fifo_full(fifo_full)
    );

    // Instantiate your UART Transmitter module
    uart_tx tx_inst (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start_reg),
        .tx_data(fifo_to_tx_data),
        .tx_out(tx_out),
        .tx_active(tx_active),
        .tx_done(tx_done)
    );

    // Control Logic: Automatically pull next byte from FIFO when idle
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            tx_start_reg <= 1'b0;
        end else begin
            if (!fifo_empty && !tx_active && !tx_start_reg) begin
                tx_start_reg <= 1'b1; // Trigger read and start transmit
            end else begin
                tx_start_reg <= 1'b0;
            end
        end
    end

endmodule