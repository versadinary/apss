`timescale 1ns / 1ps

module gpio_sb_ctrl_tb();

   localparam PAD_NUM = 32;
   localparam NBIT_PADCFG = 4;

   logic      clk_i;
   logic      rst_i;
   logic      req_i;
   logic      write_enable_i;
   logic [31:0] addr_i;
   logic [31:0] write_data_i;
   logic [31:0] read_data_o;
   logic        interrupt_request_o;
   logic        interrupt_return_i;
   logic        ready_o;
   logic [PAD_NUM-1:0] gpio_in;
   logic [PAD_NUM-1:0] gpio_in_sync;
   logic [PAD_NUM-1:0] gpio_out;
   logic [PAD_NUM-1:0] gpio_dir;
   logic [PAD_NUM-1:0][NBIT_PADCFG-1:0] gpio_padcfg;
   logic                                interrupt;

   gpio_sb_ctrl #( .PAD_NUM(PAD_NUM), .NBIT_PADCFG(NBIT_PADCFG) )
   DUT (.*);

   initial clk_i = 0;

   always #5 clk_i = ~clk_i;

   initial begin
      // reset sequence
      rst_i = 1;
      repeat (5) @ (posedge clk_i);
      @ (negedge clk_i);
      rst_i = 0;

      // main logic
      @ (posedge clk_i);
      write_to_register(32'h00, 32'h11);
      write_to_register(32'h04, 32'h22);
      repeat (16) @ (posedge clk_i);
      write_to_register(32'h0C, 32'h33);
      write_to_register(32'h00, 32'h44);
      repeat (10) @ (posedge clk_i);
      write_to_register(32'h04, 32'h55);
      @ (posedge clk_i);

      read_from_register(32'h0C);
      read_from_register(32'h00);
      read_from_register(32'h04);


   end

   task automatic write_to_register(input logic [31:0] reg_addr, input logic [31:0] reg_data);
      @ (posedge clk_i);
      req_i = 1;
      write_enable_i = 1;
      addr_i = reg_addr;
      write_data_i = reg_data;
      // while (~ready_o) @ (posedge clk_i);
      @(posedge clk_i iff ready_o);
      write_enable_i = 0;
      req_i = 0;
   endtask

   task automatic read_from_register(input logic [31:0] reg_addr);
      @ (posedge clk_i);
      req_i = 1;
      write_enable_i = 0;
      addr_i = reg_addr;
      while (~ready_o) @ (posedge clk_i);
      write_enable_i = 0;
      req_i = 0;
   endtask

endmodule
