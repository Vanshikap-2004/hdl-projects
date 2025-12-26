module FIFO8x9(
  input clk, rst,
  input RdPtrClr, WrPtrClr, 
  input RdInc, WrInc,
  input [8:0] DataIn,
  output reg [8:0] DataOut,
  input rden, wren
);

// Memory array to store 8 entries of 9-bit data
reg [8:0] fifo_array[7:0];

// 3-bit read/write pointers (only 3 bits needed to address 8 locations)
reg [2:0] wrptr, rdptr;

// ============ Pointer Control Logic ============

// Write Pointer
always @(posedge clk or posedge rst) begin
  if (rst || WrPtrClr)
    wrptr <= 3'b000;         // Reset write pointer
  else if (WrInc)
    wrptr <= wrptr + 1;      // Increment write pointer
end

// Read Pointer
always @(posedge clk or posedge rst) begin
  if (rst || RdPtrClr)
    rdptr <= 3'b000;         // Reset read pointer
  else if (RdInc)
    rdptr <= rdptr + 1;      // Increment read pointer
end

// ============ Write Operation ============

always @(posedge clk) begin
  if (wren) begin
    fifo_array[wrptr] <= DataIn;
  end
end

// ============ Read Operation ============

always @(*) begin
  if (rden)
    DataOut = fifo_array[rdptr];
  else
    DataOut = 9'bz;  // High impedance when read not enabled
end

endmodule

