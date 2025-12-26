module FSM(
  input In1,
  input RST,
  input CLK, 
  output reg Out1
);

  // State encoding using localparam (Verilog-2001)
  localparam A = 2'b00, 
             B = 2'b01, 
             C = 2'b10;

  reg [1:0] current_state, next_state;

  // Sequential logic: state register
  always @(posedge CLK or negedge RST) begin
    if (!RST)
      current_state <= A; // async reset to state A
    else
      current_state <= next_state;
  end

  // Combinational logic: next state
  always @(*) begin
    case (current_state)
      A: begin
        if (In1)
          next_state = B;
        else
          next_state = A;
      end

      B: begin
        if (In1)
          next_state = B;
        else
          next_state = C;
      end

      C: begin
        if (In1)
          next_state = A;
        else
          next_state = C;
      end

      default: next_state = A;
    endcase
  end

  // Combinational logic: output based on state
  always @(*) begin
    case (current_state)
      A: Out1 = 1'b0;
      B: Out1 = 1'b0;
      C: Out1 = 1'b1;
      default: Out1 = 1'b0;
    endcase
  end

endmodule
