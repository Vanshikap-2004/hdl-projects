module FullAdd4(A, B, Cin, Sum, Cout);
  input [3:0] A, B;
  input Cin;
  output [3:0] Sum;
  output Cout;

  wire [4:0] result;

  assign result = A + B + Cin;

  assign Sum = result[3:0];  // Lower 4 bits as the sum
  assign Cout = result[4];   // Carry-out bit

endmodule // FullAdd4




    