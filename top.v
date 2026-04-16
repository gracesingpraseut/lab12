module top(
    input sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);
    
    wire z_onehot;
    wire z_binary;
    wire Astate, Bstate, Cstate, Dstate, Estate;
    wire [2:0] binary_state;

    // Hook up binary and one-hot state machines
    onehot oh(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(z_onehot),
        .Astate(Astate),
        .Bstate(Bstate),
        .Cstate(Cstate),
        .Dstate(Dstate),
        .Estate(Estate)
    );
    
    binary bn(
        .w(sw),
        .clk(btnC),
        .reset(btnU),
        .z(z_binary),
        .state(binary_state)
    );
    
    assign led[0] = z_onehot;
    assign led[1] = z_binary;
    assign led[2] = Astate;
    assign led[3] = Bstate;
    assign led[4] = Cstate;
    assign led[5] = Dstate;
    assign led[6] = Estate;
    assign led[9:7] = binary_state;

endmodule