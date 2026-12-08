module test_sb_ctrl (
    input  logic        clk_i,
    input  logic        rst_i,
    input  logic [31:0] addr_i,
    input  logic        req_i,
    input  logic [31:0] write_data_i,
    input  logic        write_enable_i,
    output logic [31:0] read_data_o,
    output logic        ready_o
);


    logic write_request;
    assign write_request = req_i & write_enable_i;

    logic [31:0] controller_registers [8];

    logic [2:0] delay;

    logic waiting_done;
    assign waiting_done = (delay == 7);

    logic was_request;

    always_ff @ (posedge clk_i) begin
        if (rst_i) was_request <= 1'b0;
        else begin
           if (waiting_done) was_request <= 1'b0;
           else if (req_i) was_request <= 1'b1;
        end
    end

    assign ready_o = was_request & waiting_done;

    always_ff @ (posedge clk_i) begin
        if (rst_i) delay <= 3'd0;
        else begin
            if (was_request) delay <= delay + 1;
            if (waiting_done) delay <= 3'd0;
        end
    end

    always_ff @ (posedge clk_i) begin
        if (rst_i) begin
            for (int i = 0; i < 8; i++)
                controller_registers[i] <= 'd0;
        end
        else begin
            if (write_request) begin
                case (addr_i)
                     32'h00: controller_registers[0] <= write_data_i;
                     32'h04: controller_registers[1] <= write_data_i;
                     32'h08: controller_registers[2] <= write_data_i;
                     32'h0C: controller_registers[3] <= write_data_i;
                     32'h10: controller_registers[4] <= write_data_i;
                     32'h14: controller_registers[5] <= write_data_i;
                     32'h18: controller_registers[6] <= write_data_i;
                     32'h1C: controller_registers[7] <= write_data_i;
                endcase
            end
        end
    end

    always_ff @ (posedge clk_i) begin
        case (addr_i)
             32'h00: read_data_o <= controller_registers[0];
             32'h04: read_data_o <= controller_registers[1];
             32'h08: read_data_o <= controller_registers[2];
             32'h0C: read_data_o <= controller_registers[3];
             32'h10: read_data_o <= controller_registers[4];
             32'h14: read_data_o <= controller_registers[5];
             32'h18: read_data_o <= controller_registers[6];
             32'h1C: read_data_o <= controller_registers[7];
             default: read_data_o <= 32'd0;
        endcase
    end

endmodule
