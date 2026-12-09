module gpio_sb_ctrl #(
                      parameter PAD_NUM = 32,
                      parameter NBIT_PADCFG = 4
                      )
   (
    input logic                                 clk_i,
    input logic                                 rst_i,
    input logic                                 req_i,
    input logic                                 write_enable_i,
    input logic [31:0]                          addr_i,
    input logic [31:0]                          write_data_i,
    output logic [31:0]                         read_data_o,
    output logic                                interrupt_request_o,
    input logic                                 interrupt_return_i,
    output logic                                ready_o,
    input logic [PAD_NUM-1:0]                   gpio_in,
    output logic [PAD_NUM-1:0]                  gpio_in_sync,
    output logic [PAD_NUM-1:0]                  gpio_out,
    output logic [PAD_NUM-1:0]                  gpio_dir,
    output logic [PAD_NUM-1:0][NBIT_PADCFG-1:0] gpio_padcfg
    );

   logic                                        dft_cg_enable_i;
   logic                                        HCLK;
   logic                                        HRESETn;
   logic [31:0]                                 PADDR;
   logic [31:0]                                 PWDATA;
   logic                                        PWRITE;
   logic                                        PSEL;
   logic                                        PENABLE;
   logic [31:0]                                 PRDATA;
   logic                                        PREADY;
   logic                                        PSLVERR;

   logic                                        transaction;
   logic                                        handshake;
   logic                                        interrupt;


   assign dft_cg_enable_i = 1'b0;
   assign HCLK = clk_i;
   assign HRESETn = ~rst_i;
   assign PADDR = addr_i;
   assign PWDATA = write_data_i;
   assign PWRITE = write_enable_i;
   assign read_data_o = PRDATA;
   assign interrupt_request_o = interrupt;

   always_ff @ (posedge clk_i) begin
      if (rst_i) begin
         transaction <= 1'b0;
      end
      else begin
         if (req_i) transaction <= 1'b1;
         if (handshake) transaction <= 1'b0;
      end
   end

   assign PSEL = transaction;

   always_ff @ (posedge clk_i) begin
      if (rst_i) PENABLE <= 1'b0;
      else begin
         if (transaction) PENABLE <= 1'b1;
         if (handshake) PENABLE <= 1'b0;
      end
   end

   assign handshake = PREADY & PENABLE;
   assign ready_o = handshake;

   apb_gpio #(.APB_ADDR_WIDTH(32), .PAD_NUM(PAD_NUM), .NBIT_PADCFG(NBIT_PADCFG)) GPIO
     (
      .HCLK,
      .HRESETn,
      .dft_cg_enable_i,
      .PADDR,
      .PWDATA,
      .PWRITE,
      .PSEL,
      .PENABLE,
      .PRDATA,
      .PREADY,
      .PSLVERR,
      .gpio_in,
      .gpio_in_sync,
      .gpio_out,
      .gpio_dir,
      .gpio_padcfg,
      .interrupt
      );

endmodule
