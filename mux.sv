`timescale 1ns/1ps
module mux (

    input  logic a,
    input  logic b,
    input  logic sel,
    output logic y

);

    assign y = (sel == 1'b0) ? a : b;

endmodule
