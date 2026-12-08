`timescale 1ns / 1ps
module apb_gpio_tb();

   localparam  APB_ADDR_WIDTH = 32;
   localparam   PAD_NUM        = 32;
   localparam   NBIT_PADCFG    = 4;

   logic       HCLK;
   logic       HRESETn;
   logic       dft_cg_enable_i;
   logic [APB_ADDR_WIDTH-1:0] PADDR;
   logic [31:0]               PWDATA;
   logic                      PWRITE;
   logic                      PSEL;
   logic                      PENABLE;
   logic [31:0]               PRDATA;
   logic                      PREADY;
   logic                      PSLVERR;
   logic [PAD_NUM-1:0]        gpio_in;
   logic [PAD_NUM-1:0]        gpio_in_sync;
   logic [PAD_NUM-1:0]        gpio_out;
   logic [PAD_NUM-1:0]        gpio_dir;
   logic [PAD_NUM-1:0][NBIT_PADCFG-1:0] gpio_padcfg;
   logic                                interrupt;

   apb_gpio #(.APB_ADDR_WIDTH(APB_ADDR_WIDTH),
              .PAD_NUM(PAD_NUM),
              .NBIT_PADCFG(NBIT_PADCFG)) DUT (.*);

   initial #1000 $finish();

   initial HCLK = 0;
   always #5 HCLK = ~HCLK;

   initial begin
      HRESETn = 0;
      repeat (5) @ (posedge HCLK);
      @ (negedge HCLK);
      HRESETn = 1;
      @ (posedge HCLK);
      
      // write
      PADDR = 32'd0;
      PWRITE = 1;
      PSEL = 1;
      PENABLE = 0;
      PWDATA = 32'h0000000f;
      @ (posedge HCLK);
      PENABLE = 1;
      while (PREADY == 1'b0) @ (posedge HCLK);
      @ (posedge HCLK);
      PENABLE = 0;
      @ (posedge HCLK);
      // read
      PWRITE = 0;
      @ (posedge HCLK);
      PENABLE = 1;
      while (PREADY == 1'b0) @ (posedge HCLK);
      @ (posedge HCLK);
      PENABLE = 0;

   end


endmodule
