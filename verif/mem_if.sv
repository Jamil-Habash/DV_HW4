interface mem_if(input logic clk);

    logic write;
    logic read;
    logic [7:0] data_in;
    logic [15:0] address;
    logic [8:0] data_out;

    always @(posedge clk) begin
        if (read && write)
            $error("READ and WRITE active together!");
    end

    clocking cb @(posedge clk);
        output write, read, data_in, address;
        input data_out;
    endclocking
  
  modport TEST (clocking cb, input clk);
  modport DUT (input clk, write, read, data_in, address, output data_out);

endinterface
