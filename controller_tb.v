`timescale 1ns/1ps

module controller_tb;
    reg  reset;
    reg  enable;
    reg  input_a;
    reg  input_b;
    wire out;

    integer mismatches;

    
    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .out(out)
    );

    task apply_vector;
        input [7:0] id_b3, id_b2, id_b1;
        input       r, e, a, b, exp;
        begin
            reset   = r;
            enable  = e;
            input_a = a;
            input_b = b;
            #1;
            $display("T%c%c%c | reset=%b enable=%b a=%b b=%b | expected=%b observed=%b",
                     id_b3, id_b2, id_b1, reset, enable, input_a, input_b, exp, out);
            if (out !== exp) begin
                mismatches = mismatches + 1;
            end
        end
    endtask

    initial begin
        mismatches = 0;

        // 16 vectors from practice-data.csv (T01-T16)
        apply_vector("0", "0", "1", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        apply_vector("0", "0", "2", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        apply_vector("0", "0", "3", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        apply_vector("0", "0", "4", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        apply_vector("0", "0", "5", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        apply_vector("0", "0", "6", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        apply_vector("0", "0", "7", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        apply_vector("0", "0", "8", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        apply_vector("0", "0", "9", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        apply_vector("0", "1", "0", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        apply_vector("0", "1", "1", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        apply_vector("0", "1", "2", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        apply_vector("0", "1", "3", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        apply_vector("0", "1", "4", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        apply_vector("0", "1", "5", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        apply_vector("0", "1", "6", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);

        // Edge case: missing/unknown input_b propagated as X (not silently forced to 0)
        apply_vector("X", "0", "1", 1'b0, 1'b1, 1'b1, 1'bx, 1'bx);

        // Constraint violation check: reset asserted while enable/inputs are active
        apply_vector("V", "0", "1", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);

        $display("SUMMARY | mismatches=%0d", mismatches);
        $finish;
    end
endmodule