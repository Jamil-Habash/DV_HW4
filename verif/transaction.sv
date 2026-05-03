package transaction_pkg;

  class Transaction;
    
      rand bit [15:0] address;
      rand bit [7:0] data_in;
      bit [8:0] data_out;
      bit [8:0] expected_data;
    
      static int error = 0;

      function new();
          address = $urandom_range(16'hFFFF);
          data_in = $urandom_range(8'hFF);
      endfunction

      function void print_data_out();
          $display("Time=%0t Data_out=%0h", $time, data_out);
      endfunction

      static function void print_error();
          $display("Total Errors = %0d at time %0t", error, $time);
      endfunction

      function void compute_expected();
          expected_data = {^data_in, data_in};
      endfunction

      function void check();
          if (data_out != expected_data) begin
              error++;
              $display("ERROR: addr=%0h expected=%0h got=%0h",
                        address, expected_data, data_out);
          end else begin
            $display("PASS:  addr=%0h data_out=%0h expected=%0h", address, data_out, expected_data);
          end
      endfunction

      function Transaction copy();
          copy = new();
          copy.address = this.address;
          copy.data_in = this.data_in;
          copy.data_out = this.data_out;
          copy.expected_data = this.expected_data;
      endfunction
    
  endclass

endpackage
