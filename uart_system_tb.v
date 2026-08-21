`timescale 1ns / 1ps

module uart_system_tb;
    reg clk;
    reg rst;
    reg wr_en;
    reg [7:0] data_in;
    wire tx_out;
    wire fifo_full;
    wire fifo_empty;
    wire tx_done;

    // Instantiate the complete Top-Level UART System with FIFO
    uart_top_system uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .data_in(data_in),
        .tx_out(tx_out),
        .fifo_full(fifo_full),
        .fifo_empty(fifo_empty),
        .tx_done(tx_done)
    );

    // Generate Clock Signal (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Setup new waveform target file
        $dumpfile("uart_system_sim.vcd");
        $dumpvars(0, uart_system_tb);

        // Initialize Everything
        clk = 0;
        rst = 1;
        wr_en = 0;
        data_in = 8'h00;

        #20;
        rst = 0; // Release Reset
        #10;

        // --- BURST WRITE DATA INTO THE FIFO QUEUE ---
        // Push Byte 1: 0x11
        data_in = 8'h11; wr_en = 1; #10;
        // Push Byte 2: 0x22
        data_in = 8'h22; wr_en = 1; #10;
        // Push Byte 3: 0x33
        data_in = 8'h33; wr_en = 1; #10;
        
        wr_en = 0; // Stop writing to queue

        // Let the system automatically transmit the data from queue
        // We wait for all bytes to stream out sequentially
        wait(fifo_empty && tx_done);
        #100;

        $finish;
    end
endmodule