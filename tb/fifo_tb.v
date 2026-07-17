`timescale 1ns/1ps

//------------------------------------------------------------
// Testbench  : fifo_tb
// DUT        : fifo
// Description: Functional verification of a parameterized
//              synchronous FIFO.
// Author     : Yash Khodre
//------------------------------------------------------------

module fifo_tb;
    parameter DATA_WIDTH  = 8;
    parameter DEPTH = 8;

    // Testbench Signals
    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] data_in;

    wire [DATA_WIDTH-1:0] data_out;
    wire full;
    wire empty;

    // DUT Instantiation
    fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH)
    ) uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock Generation (10 ns Clock Period)

    initial clk = 0;
    always #5 clk = ~clk;

    // Test Sequence

    initial begin 

        $dumpfile("fifo.vcd");
        $dumpvars(0, fifo_tb);

        // $monitor("Time=%0t | reset=%b | wr_en=%b | rd_en=%b | data_in=%h | data_out=%h | count=%0d | full=%b | empty=%b",
          //   $time, reset, wr_en, rd_en, data_in, data_out, uut.count, full, empty);
        $display("     Synchronous FIFO Verification Started");

        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #20;

        reset = 0;

        #10;

        // Test Case : Single Write Verification

        wr_en = 1;
        data_in = 8'hA5;

        #10;

        wr_en = 0;

        #10;

    $display("\n========== Single Write Test Completed ==========");
    $display("Count     = %0d", uut.count);
    $display("Write Ptr = %0d", uut.wr_ptr);
    $display("Read Ptr  = %0d", uut.rd_ptr);
    $display("Full      = %b", full);
    $display("Empty     = %b", empty);

    // Test Case : Multiple Write Verification

    $display("\n========= Multiple Write Test =======");

    wr_en = 1;
    data_in = 8'h3C;
    #10;

    data_in = 8'hF0;
    #10;

    data_in = 8'h12;
    #10;

    wr_en = 0;
    #10;

    $display("\n======== Multiple Write Test Completed =====");

    $display("count     = %d", uut.count);
    $display("Write Ptr = %d", uut.wr_ptr);
    $display("Read Ptr  = %d", uut.rd_ptr);

    $display("Memory[0] = %h", uut.mem[0]);
    $display("Memory[1] = %h", uut.mem[1]);
    $display("Memory[2] = %h", uut.mem[2]);
    $display("Memory[3] = %h", uut.mem[3]);

    $display("full      = %b", full);
    $display("empty     = %b", empty);

    // Test Case  : Single Read Verification

    $display("\n======== Single read test =====");

    rd_en = 1;

    #10;

    rd_en = 0;

    #10;

    $display("\n======= Single read test completed ==");

    $display("data out = %h", data_out);
    $display("Count = %0d", uut.count); // internal signals accessed using uut.signal name.
    $display("Write ptr = %0d", uut.wr_ptr);
    $display("Read ptr = %0d", uut.rd_ptr);
    $display("Full = %b", full);
    $display("Empty = %b", empty); // output ports accessed directly through the connecting testbench wires.
    
    // Test Case : Multiple Read Verification
    $display("\n===== Multiple read test====");

    rd_en = 1;
    #10;
    $display("Read 1 = %h", data_out);

    rd_en = 0;
    #10;

    rd_en = 1;
    #10;
    $display("Read 2 = %h", data_out);
    
    rd_en = 0;
    #10;

    rd_en = 1;
    #10;
    $display("Read 3 = %h", data_out);

    rd_en = 0;
    #10;

    $display("\n======= Multiple read test completed ====");

    $display("Count = %0d", uut.count);
    $display("Write ptr = %0d", uut.wr_ptr);
    $display("Read ptr = %0d", uut.rd_ptr);
    $display("Full = %b", full);
    $display("Empty = %b", empty);

    // Prepare FIFO for Simultaneous Read/Write Test

    $display("\n========== Preparing FIFO ==========");

    wr_en   = 1;
    data_in = 8'h55;

    #10;

    wr_en = 0;

    #10;

    // Test Case : Simultaneous Read & Write Verification

    $display("\n========== Simultaneous Read & Write Test ==========");

    wr_en   = 1;
    rd_en   = 1;
    data_in = 8'hAA;

    #10;

    wr_en = 0;
    rd_en = 0;

    #10;

    $display("\n========== Simultaneous Read & Write Completed ==========");

    $display("Data Out  = %h", data_out);
    $display("Count     = %0d", uut.count);
    $display("Write Ptr = %0d", uut.wr_ptr);
    $display("Read Ptr  = %0d", uut.rd_ptr);
    $display("Full      = %b", full);
    $display("Empty     = %b", empty);

  
    // Test Case : Overflow Verification
    $display("\n========== Overflow Test ==========");

    wr_en = 1;

    data_in = 8'h11;
    #10;

    data_in = 8'h22;
    #10;

    data_in = 8'h33;
    #10;

    data_in = 8'h44;
    #10;

    data_in = 8'h55;
    #10;

    data_in = 8'h66;
    #10;

    data_in = 8'h77;
    #10;
    
    // This write should be ignored because FIFO is full
    data_in = 8'hFF;
    #10;

    wr_en = 0;
    #10;

    $display("\n========== Overflow Test Completed ==========");

    $display("count = %0d", uut.count);
    $display("Write Ptr = %0d", uut.wr_ptr);
    $display("Read Ptr  = %0d", uut.rd_ptr);

    $display("full = %b", full);
    $display("empty = %b", empty);

    // Check whether FF was written or not
    $display("Memory[7] = %h", uut.mem[7]);
    
    // Prepare FIFO for Underflow Verification
    $display("\n========== Preparing for Underflow Test ==========");

    rd_en = 1;

    #80;      // 8 reads × 10 ns each

    rd_en = 0;

    #10;
    // Test Case 8 : Underflow Verification
    $display("\n========== Underflow Test ==========");

    rd_en = 1;

    #10;

    rd_en = 0;

    #10;

    $display("\n========== Underflow Test Completed ==========");

    $display("Count     = %0d", uut.count);
    $display("Write Ptr = %0d", uut.wr_ptr);
    $display("Read Ptr  = %0d", uut.rd_ptr);

    $display("Full      = %b", full);
    $display("Empty     = %b", empty);

    #20;
    $finish;

    end

endmodule