// Implement binary state machine
module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0] state
);
    
    wire q2, q1, q0;
    wire Q2next, Q1next, Q0next;
    
    dff q2dff(.Default(1'b0), .D(Q2next), .clk(clk), .reset(reset), .Q(q2));
    dff q1dff(.Default(1'b0), .D(Q1next), .clk(clk), .reset(reset), .Q(q1));
    dff q0dff(.Default(1'b0), .D(Q0next), .clk(clk), .reset(reset), .Q(q0));
    
    assign Q2next = (q2 & w) | (q1 & q0 & w);
    assign Q1next = (q0 & ~q1) | (q1 & ~q0) | (w & ~q0 & ~q2);
    assign Q0next = (q0 & q1 & ~w) | (w & ~q0 & ~q2) | (w & ~q1 & ~q2) | (~q0 & ~q1 & ~w);
    
    assign z = (~q2 & q1 & ~q0) | (q2 & ~q1 & ~q0);
    
    assign state = {q2, q1, q0};
    
endmodule