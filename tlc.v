// tlc.v  - Traffic light controller
module traffic_light_controller (
    input  wire clk,
    input  wire reset_n,
    output reg  [2:0] ns_light,
    output reg  [2:0] ew_light
);

    // Encodings: {R,Y,G}
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    // States
    localparam S_NS_GREEN  = 3'd0;
    localparam S_NS_YELLOW = 3'd1;
    localparam S_ALL_RED_1 = 3'd2;
    localparam S_EW_GREEN  = 3'd3;
    localparam S_EW_YELLOW = 3'd4;
    localparam S_ALL_RED_2 = 3'd5;

    reg [2:0] state, next_state;
    reg [15:0] timer;

    // Durations (clock cycles)
    localparam integer T_NS_GREEN   = 10;
    localparam integer T_NS_YELLOW  = 3;
    localparam integer T_ALL_RED    = 2;
    localparam integer T_EW_GREEN   = 10;
    localparam integer T_EW_YELLOW  = 3;

    // State + timer update
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            state <= S_NS_GREEN;
            timer <= T_NS_GREEN - 1;
        end else begin
            if (timer == 0) begin
                state <= next_state;
                case (next_state)
                    S_NS_GREEN:   timer <= T_NS_GREEN  - 1;
                    S_NS_YELLOW:  timer <= T_NS_YELLOW - 1;
                    S_ALL_RED_1:  timer <= T_ALL_RED   - 1;
                    S_EW_GREEN:   timer <= T_EW_GREEN  - 1;
                    S_EW_YELLOW:  timer <= T_EW_YELLOW - 1;
                    S_ALL_RED_2:  timer <= T_ALL_RED   - 1;
                    default: begin
                        state <= S_NS_GREEN;
                        timer <= T_NS_GREEN - 1;
                    end
                endcase
            end else begin
                timer <= timer - 1'b1;
            end
        end
    end

    // Next state
    always @(*) begin
        case (state)
            S_NS_GREEN:   next_state = S_NS_YELLOW;
            S_NS_YELLOW:  next_state = S_ALL_RED_1;
            S_ALL_RED_1:  next_state = S_EW_GREEN;
            S_EW_GREEN:   next_state = S_EW_YELLOW;
            S_EW_YELLOW:  next_state = S_ALL_RED_2;
            S_ALL_RED_2:  next_state = S_NS_GREEN;
            default:      next_state = S_NS_GREEN;
        endcase
    end

    // Outputs
    always @(*) begin
        ns_light = RED;
        ew_light = RED;
        case (state)
            S_NS_GREEN: begin
                ns_light = GREEN;
                ew_light = RED;
            end
            S_NS_YELLOW: begin
                ns_light = YELLOW;
                ew_light = RED;
            end
            S_ALL_RED_1: begin
                ns_light = RED;
                ew_light = RED;
            end
            S_EW_GREEN: begin
                ns_light = RED;
                ew_light = GREEN;
            end
            S_EW_YELLOW: begin
                ns_light = RED;
                ew_light = YELLOW;
            end
            S_ALL_RED_2: begin
                ns_light = RED;
                ew_light = RED;
            end
        endcase
    end

endmodule
