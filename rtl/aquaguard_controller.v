
`timescale 1ns/1ps

module aquaguard_controller #(
    parameter integer FLOW_TIMEOUT = 4
) (
    input wire clk,
    input wire rst,
    input wire soil_dry,
    input wire flow_detected,
    input wire current_fault,
    input wire sensor_valid,
    input wire manual_stop,
    input wire fault_reset,

    output wire pump_enable,
    output reg fault_latched,
    output reg [1:0] state
);

    localparam IDLE       = 2'b00;
    localparam IRRIGATING = 2'b01;
    localparam FAULT      = 2'b10;

    reg [31:0] flow_counter;

    // Pump output safety conditions
    assign pump_enable =
        (state == IRRIGATING) &&
        sensor_valid &&
        !current_fault &&
        !manual_stop &&
        !fault_latched;

    always @(posedge clk) begin

        if (rst) begin
            state <= IDLE;
            flow_counter <= 0;
            fault_latched <= 0;
        end

        else if (!sensor_valid || current_fault) begin
            state <= FAULT;
            flow_counter <= 0;
            fault_latched <= 1;
        end

        else if (state == FAULT) begin
            flow_counter <= 0;

            if (fault_reset && !manual_stop) begin
                state <= IDLE;
                fault_latched <= 0;
            end
        end

        else if (manual_stop) begin
            state <= IDLE;
            flow_counter <= 0;
        end

        else begin

            case (state)

                IDLE: begin
                    flow_counter <= 0;

                    if (soil_dry)
                        state <= IRRIGATING;
                end

                IRRIGATING: begin

                    if (!soil_dry) begin
                        state <= IDLE;
                        flow_counter <= 0;
                    end

                    else if (flow_detected) begin
                        flow_counter <= 0;
                    end

                    else if (flow_counter >= FLOW_TIMEOUT - 1) begin
                        state <= FAULT;
                        fault_latched <= 1;
                        flow_counter <= 0;
                    end

                    else begin
                        flow_counter <= flow_counter + 1;
                    end

                end

                default: begin
                    state <= IDLE;
                    flow_counter <= 0;
                end

            endcase

        end

    end

endmodule
