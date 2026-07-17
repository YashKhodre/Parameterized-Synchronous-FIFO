`timescale 1ns/1ps
//------------------------------------------------------------
// Module Name : fifo
// Description : Parameterized Synchronous FIFO
// Author      : Yash Khodre
// Language    : Verilog HDL
//------------------------------------------------------------

module fifo #( // # means this module has parameters that can be customized.
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 8 // This module accepts configurable parameters.
)(
    input clk,
    input reset,
    input wr_en,
    input rd_en,
    input [DATA_WIDTH-1:0] data_in,

    output reg [DATA_WIDTH-1:0] data_out,
    output full,
    output empty
);

reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
reg [$clog2(DEPTH)-1:0] wr_ptr;//$clog2: cal the min no. of bits rewuired to represent DEPTH address.
reg [$clog2(DEPTH)-1:0] rd_ptr;

reg [$clog2(DEPTH+1)-1:0] count;

assign full = (count == DEPTH);
assign empty = (count == 0);

always @(posedge clk or posedge reset) begin
    if(reset) begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        count  <= 0;
        data_out <=0;

end
    else begin
        if(wr_en && !full) begin // Write logic 

        mem[wr_ptr] <= data_in;

        if (wr_ptr == DEPTH-1)
           wr_ptr <= 0;
        else 
           wr_ptr <= wr_ptr + 1;   
end

        if(rd_en && !empty) begin // Read logic

        data_out <= mem[rd_ptr];

        if (rd_ptr == DEPTH - 1)
           rd_ptr <= 0;
        else 
        rd_ptr <= rd_ptr + 1;   
end 
     
        if (wr_en && !full && !(rd_en && !empty)) begin
            count <= count + 1;
        end            

        else if (rd_en && !empty && !(wr_en && !full)) begin
            count <= count - 1;
        end

        else begin 
            count <= count;
        end

end
end 
endmodule 
