`timescale 1ns/1ps

module traffic_light_tb;

reg        clk;
reg        rst_n;
reg  [1:0] ai_code;
wire [2:0] light_N;
wire [2:0] light_S;
wire [2:0] light_E;
wire [2:0] light_W;

integer file_handle;
integer ai_value;
integer result_file;
integer scan_count;

traffic_light_ctrl dut (
    .clk    (clk),
    .rst_n  (rst_n),
    .ai_code(ai_code),
    .light_N(light_N),
    .light_S(light_S),
    .light_E(light_E),
    .light_W(light_W)
);

// Clock generator
initial clk = 0;
always #5 clk = ~clk;

initial begin

    $display("====================================");
    $display("  AI Traffic Light Controller Sim  ");
    $display("  Thariq | Tagore Engineering Clg  ");
    $display("====================================\n");

    // Dump waveform
    $dumpfile("traffic.vcd");
    $dumpvars(0, traffic_light_tb);

    // ================= RESET =================
    $display("[INFO] Applying reset...");
    rst_n   = 0;
    ai_code = 2'b00;

    repeat(3) @(posedge clk);

    rst_n = 1;
    $display("[INFO] Reset released. FSM starting.\n");

    // ================= FILE READ =================
    $display("[INFO] Reading AI decision from Python...");

    file_handle = $fopen("C:/Users/admin/OneDrive/Desktop/AI TRAFFIC LIGHT- VLSI PROJECT/ai_decision.txt", "r");

    if (file_handle == 0) begin
        $display("[ERROR] Cannot open ai_decision.txt!");
        $display("[ERROR] Run get_decision.py first!");
        $finish;
    end

    ai_value = 0; // initialize
    scan_count = $fscanf(file_handle, "%d", ai_value);
    $fclose(file_handle);

    if (scan_count != 1) begin
        $display("[ERROR] Failed to read integer from file!");
        $finish;
    end

    if (ai_value < 0 || ai_value > 3) begin
        $display("[ERROR] Invalid AI value: %0d", ai_value);
        $finish;
    end

    $display("[DEBUG] ai_value = %0d", ai_value);
    $display("[INFO] AI Decision loaded: %0d (binary: %02b)\n",
              ai_value, ai_value[1:0]);

    // ================= APPLY INPUT =================
    ai_code = ai_value[1:0];
    @(posedge clk);

    $display("[INFO] Applied ai_code = %02b to hardware", ai_code);

    repeat(5) @(posedge clk);
    #1;

    // ================= OUTPUT =================
    $display("====================================");
    $display("       SIMULATION RESULTS          ");
    $display("====================================");

    $display("  AI Code : %02b", ai_code);

    $display("  Light N : %03b (R=%b Y=%b G=%b)",
              light_N, light_N[2], light_N[1], light_N[0]);

    $display("  Light S : %03b (R=%b Y=%b G=%b)",
              light_S, light_S[2], light_S[1], light_S[0]);

    $display("  Light E : %03b (R=%b Y=%b G=%b)",
              light_E, light_E[2], light_E[1], light_E[0]);

    $display("  Light W : %03b (R=%b Y=%b G=%b)",
              light_W, light_W[2], light_W[1], light_W[0]);

    $display("");

    // ================= SELF CHECK =================
    $display("  Self-Check:");

    case (ai_code)
        2'b00: begin
            if (light_N==3'b001 && light_S==3'b001 && light_E==3'b001 && light_W==3'b001)
                $display("  [PASS] CLEAR: All GREEN correct!");
            else
                $display("  [FAIL] CLEAR state wrong!");
        end

        2'b01: begin
            if (light_N==3'b001 && light_S==3'b001 && light_E==3'b100 && light_W==3'b100)
                $display("  [PASS] LIGHT: N/S Green E/W Red correct!");
            else
                $display("  [FAIL] LIGHT state wrong!");
        end

        2'b10: begin
            if (light_N==3'b001 && light_S==3'b001 && light_E==3'b010 && light_W==3'b010)
                $display("  [PASS] HEAVY: N/S Green E/W Yellow correct!");
            else
                $display("  [FAIL] HEAVY state wrong!");
        end

        2'b11: begin
            if (light_N==3'b100 && light_S==3'b100 && light_E==3'b100 && light_W==3'b100)
                $display("  [PASS] EMERGENCY: All RED correct!");
            else
                $display("  [FAIL] EMERGENCY state wrong!");
        end
    endcase

    // ================= SAVE RESULT =================
    result_file = $fopen("sim_result.txt", "w");

    if (result_file == 0) begin
        $display("[ERROR] Cannot open sim_result.txt for writing!");
    end else begin
        $fdisplay(result_file, "AI_CODE=%02b", ai_code);
        $fdisplay(result_file, "LIGHT_N=%03b", light_N);
        $fdisplay(result_file, "LIGHT_S=%03b", light_S);
        $fdisplay(result_file, "LIGHT_E=%03b", light_E);
        $fdisplay(result_file, "LIGHT_W=%03b", light_W);
        $fclose(result_file);
    end

    $display("\n[INFO] Results saved to sim_result.txt");
    $display("[INFO] Simulation complete!\n");

    $finish;
end

endmodule