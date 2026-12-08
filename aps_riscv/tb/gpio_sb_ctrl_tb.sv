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
   end
  

endmodule
