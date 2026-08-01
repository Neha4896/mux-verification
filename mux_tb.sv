`timescale 1ns/1ps

module mux_tb;

    // Testbench signals
    logic a;
    logic b;
    logic sel;
    logic y;

    // Variable to store expected output
    logic expected;

    // Instantiate the DUT
    mux dut (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    // Generate waveform
	initial begin
    $timeformat(-9, 0, " ns", 6);   // Display time in nanoseconds

    $dumpfile("dump.vcd");
    $dumpvars(0, mux_tb);
	end

    // Apply test vectors
    initial begin

        $display("----------------------------------------------------");
        $display("Time\tA\tB\tSEL\tY\tExpected\tResult");
        $display("----------------------------------------------------");

        // Test Case 1
        a = 0; b = 0; sel = 0;
        #10;
        expected = (sel == 0) ? a : b;
        if (y == expected)
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tPASS",
                     $time,a,b,sel,y,expected);
        else
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tFAIL",
                     $time,a,b,sel,y,expected);

        // Test Case 2
        a = 1; b = 0; sel = 0;
        #10;
        expected = (sel == 0) ? a : b;
        if (y == expected)
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tPASS",
                     $time,a,b,sel,y,expected);
        else
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tFAIL",
                     $time,a,b,sel,y,expected);

        // Test Case 3
        a = 0; b = 1; sel = 1;
        #10;
        expected = (sel == 0) ? a : b;
        if (y == expected)
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tPASS",
                     $time,a,b,sel,y,expected);
        else
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tFAIL",
                     $time,a,b,sel,y,expected);

        // Test Case 4
        a = 1; b = 1; sel = 1;
        #10;
        expected = (sel == 0) ? a : b;
        if (y == expected)
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tPASS",
                     $time,a,b,sel,y,expected);
        else
            $display("%0t\t%b\t%b\t%b\t%b\t%b\t\tFAIL",
                     $time,a,b,sel,y,expected);

        $display("----------------------------------------------------");
        $display("Simulation Completed");
        $display("----------------------------------------------------");

        $finish;

    end

endmodule
