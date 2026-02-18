module top (
    input [6:0] sw,
    output [1:0] led
);

    wire circuitA_output;

    circuit_a inst_a(
        .A(sw[0]),
        .B(sw[1]),
        .C(sw[2]),
        .D(sw[3]),
        .Y(circuitA_output) 
    );

    circuit_b inst_b(
        .A(circuitA_output),  
        .B(sw[4]),
        .C(sw[5]),
        .D(sw[6]),
        .Y(led[1])
    );

    assign led[0] = circuitA_output;

endmodule