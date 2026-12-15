`ifndef SIM_BTNS_V
`define SIM_BTNS_V

module sim_btns(
  input             clock,
  output reg [31:0] btns_out
);
  always @(posedge clock) begin
    btns_out <= $c32("sim_get_btns()");
  end
endmodule

`endif
