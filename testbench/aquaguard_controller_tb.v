
`timescale 1ns/1ps

module aquaguard_controller_tb;

    reg clk;
    reg rst;
    reg soil_dry;
    reg flow_detected;
    reg current_fault;
    reg sensor_valid;
    reg manual_stop;
    reg fault_reset;

    wire pump_enable;
    wire fault_latched;
    wire [1:0] state;

    aquaguard_controller #(
        .FLOW_TIMEOUT(4)
    ) dut (
        .clk(clk),
        .rst(rst),
        .soil_dry(soil_dry),
        .flow_detected(flow_detected),
        .current_fault(current_fault),
        .sensor_valid(sensor_valid),
        .manual_stop(manual_stop),
        .fault_reset(fault_reset),
        .pump_enable(pump_enable),
        .fault_latched(fault_latched),
        .state(state)
    );

    // Generate clock
    always #5 clk = ~clk;

    // Wait for one clock cycle
    task tick;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    initial begin

        $dumpfile("simulation/aquaguard.vcd");
        $dumpvars(0, aquaguard_controller_tb);

        clk = 0;
        rst = 1;
        soil_dry = 0;
        flow_detected = 0;
        current_fault = 0;
        sensor_valid = 1;
        manual_stop = 0;
        fault_reset = 0;

        tick;
        rst = 0;

        // TEST 1: Reset
        if (state !== 2'b00 || pump_enable !== 0)
            $fatal(1, "TEST 1 FAILED");

        $display("TEST 1 PASSED: Reset");

        // TEST 2: Dry soil starts irrigation
        @(negedge clk);
        soil_dry = 1;
        tick;

        if (state !== 2'b01 || pump_enable !== 1)
            $fatal(1, "TEST 2 FAILED");

        $display("TEST 2 PASSED: Irrigation started");

        // TEST 3: Flow detected
        @(negedge clk);
        flow_detected = 1;
        tick;

        if (state !== 2'b01 || pump_enable !== 1)
            $fatal(1, "TEST 3 FAILED");

        $display("TEST 3 PASSED: Normal water flow");

        // TEST 4: Wet soil stops irrigation
        @(negedge clk);
        soil_dry = 0;
        flow_detected = 0;
        tick;

        if (state !== 2'b00 || pump_enable !== 0)
            $fatal(1, "TEST 4 FAILED");

        $display("TEST 4 PASSED: Irrigation stopped");

        // TEST 5: Missing flow triggers fault
        @(negedge clk);
        soil_dry = 1;
        tick;

        repeat (4)
            tick;

        if (state !== 2'b10 || pump_enable !== 0 || fault_latched !== 1)
            $fatal(1, "TEST 5 FAILED");

        $display("TEST 5 PASSED: Missing flow fault");

        // TEST 6: Clear fault safely
        @(negedge clk);
        soil_dry = 0;
        fault_reset = 1;
        tick;
        fault_reset = 0;

        if (state !== 2'b00 || fault_latched !== 0)
            $fatal(1, "TEST 6 FAILED");

        $display("TEST 6 PASSED: Fault reset");

        // TEST 7: Invalid sensor
        @(negedge clk);
        sensor_valid = 0;
        tick;

        if (state !== 2'b10 || pump_enable !== 0 || fault_latched !== 1)
            $fatal(1, "TEST 7 FAILED");

        $display("TEST 7 PASSED: Invalid sensor fault");

        // TEST 8: Recover sensor and reset
        @(negedge clk);
        sensor_valid = 1;
        fault_reset = 1;
        tick;
        fault_reset = 0;

        if (state !== 2'b00 || fault_latched !== 0)
            $fatal(1, "TEST 8 FAILED");

        $display("TEST 8 PASSED: Sensor recovery");

        // TEST 9: Abnormal current
        @(negedge clk);
        current_fault = 1;
        tick;

        if (state !== 2'b10 || pump_enable !== 0 || fault_latched !== 1)
            $fatal(1, "TEST 9 FAILED");

        $display("TEST 9 PASSED: Current fault");

        // TEST 10: Reset current fault
        @(negedge clk);
        current_fault = 0;
        fault_reset = 1;
        tick;
        fault_reset = 0;

        if (state !== 2'b00 || fault_latched !== 0)
            $fatal(1, "TEST 10 FAILED");

        $display("TEST 10 PASSED: Current fault reset");

        // TEST 11: Manual stop
        @(negedge clk);
        soil_dry = 1;
        tick;

        @(negedge clk);
        manual_stop = 1;
        #1;

        if (pump_enable !== 0)
            $fatal(1, "TEST 11 FAILED: Pump output did not stop");

        tick;
        manual_stop = 0;

        if (state !== 2'b00 || pump_enable !== 0 || fault_latched !== 0)
            $fatal(1, "TEST 11 FAILED");

        $display("TEST 11 PASSED: Manual stop");

        $display("--------------------------------");
        $display("ALL AQUAGUARD TESTS PASSED");
        $display("--------------------------------");

        #10;
        $finish;

    end

endmodule
