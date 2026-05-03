module top;

    logic clk;

    mem_if mif(clk);
  	my_mem dut(mif.DUT);
  	test tb(mif.TEST);
  
  	always #50 clk = ~clk;
  
  	initial begin
    	  $fsdbDumpfile("waves.fsdb");
    	  $fsdbDumpvars;
    	  clk = 0;
	end


endmodule
