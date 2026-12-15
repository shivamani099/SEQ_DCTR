// Code your testbench here
// or browse Examples
module tb;
  reg clk,rst,din;
  wire d_out;
  
  seq_dctr dut(clk,rst,din,d_out);
  
  always #5 clk = ~clk;
  
  initial begin
    clk=0;
    rst=1;
    
    #10 rst=0;
    @(negedge clk)din =1;
    @(negedge clk)din =0;
    @(negedge clk)din =1;
    @(negedge clk)din =1;
    @(negedge clk)din =0;
    @(negedge clk)din =1;
    @(negedge clk)din =1;
    
    @(negedge clk)
    #20 $finish();
    $monitor("time=%0t, clk=%b,rst=%b,din=%b,d_out=%b",
             $time,clk,rst,din,d_out);
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb);
  end
endmodule    