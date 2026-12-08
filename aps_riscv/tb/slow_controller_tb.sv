module slow_controller_tb();

   localparam REG0 = 32'h00;
   localparam REG1 = 32'h04;
   localparam REG2 = 32'h08;
   localparam REG3 = 32'h0C;
   localparam REG4 = 32'h10;
   localparam REG5 = 32'h14;
   localparam REG6 = 32'h18;
   localparam REG7 = 32'h1C;


   // DUT ports
   logic    clk_i;
   logic    rst_i;
   logic [31:0] addr_i;
   logic    req_i;
   logic [31:0]  write_data_i;
   logic     write_enable_i;
   logic [31:0]   read_data_o;
   logic    ready_o;

   // other user defined signals
   // logic ....

   test_sb_ctrl DUT (.*);

   initial clk_i = 0;

   always #5 clk_i = !clk_i;

   initial begin
      req_i = 0;
      rst_i = 1;
      repeat (5) @ (posedge clk_i);
      @ (negedge clk_i);
      rst_i = 0;
      repeat (5) @ (posedge clk_i);
      
      write_to_register(REG5, 32'hffff);
      write_to_register(REG1, 32'h1234);
      write_to_register(REG3, 32'h4321);
      
      read_from_register(REG5);
      read_from_register(REG1);
      read_from_register(REG3);

   end

task automatic write_to_register(input logic [31:0] reg_addr, input logic [31:0] reg_data);
      req_i = 1;
      write_enable_i = 1;
      addr_i = reg_addr;
      write_data_i = reg_data;
      repeat (2) @ (posedge clk_i);
      write_enable_i = 0;
      req_i = 0;
      while (~ready_o) @ (posedge clk_i);
endtask

task automatic read_from_register(input logic [31:0] reg_addr);
      req_i = 1;
      write_enable_i = 0;
      addr_i = reg_addr;
      repeat (2) @ (posedge clk_i);
      write_enable_i = 0;
      req_i = 0;
      while (~ready_o) @ (posedge clk_i);
endtask


endmodule
