module binary(
    input w,
    input clk,
    input reset,
    output z,
    output [2:0] state
);
    wire [2:0] Next;

    dff bit0(
        .Default(1'b0),
        .D(Next[0]),
        .clk(clk),
        .reset(reset),
        .Q(state[0])
    );

    dff bit1(
        .Default(1'b0),
        .D(Next[1]),
        .clk(clk),
        .reset(reset),
        .Q(state[1])
    );

    dff bit2(
        .Default(1'b0),
        .D(Next[2]),
        .clk(clk),
        .reset(reset),
        .Q(state[2])
    );

    assign z = (state == 3'b010) | (state == 3'b100);

    assign Next = (state == 3'b000) ? (w ? 3'b011 : 3'b001) : 
                  (state == 3'b001) ? (w ? 3'b011 : 3'b010) :
                  (state == 3'b010) ? (w ? 3'b011 : 3'b010) : 
                  (state == 3'b011) ? (w ? 3'b100 : 3'b001) :
                  (state == 3'b100) ? (w ? 3'b100 : 3'b001) :
                                      3'b000;                 

endmodule
