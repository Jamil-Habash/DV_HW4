program automatic test(mem_if.TEST mif);
    import transaction_pkg::*;
  
    Transaction gen_queue[$];
    Transaction drv_queue[$];
    Transaction mon_queue[$];
  
    localparam int trans_n = 10;

    // Generator
    task generator();
        Transaction tr;
        for (int i = 0; i < trans_n; i++) begin
            tr = new();
            tr.compute_expected();
            gen_queue.push_back(tr);
        end
    endtask

    // Driver
    task driver();
        Transaction tr;
        for (int i = 0; i < trans_n; i++) begin
            wait(gen_queue.size() > 0);
            tr = gen_queue.pop_front();
            @(mif.cb);
            mif.cb.write <= 1;
            mif.cb.read <= 0;
            mif.cb.address <= tr.address;
            mif.cb.data_in <= tr.data_in;
            @(mif.cb);
            mif.cb.write <= 0;
            drv_queue.push_back(tr.copy());
        end
    endtask

    // Monitor
    task monitor();
        Transaction src;
        Transaction t;
        for (int i = 0; i < trans_n; i++) begin
            wait(drv_queue.size() > 0);
            src = drv_queue.pop_front();
            mif.cb.read <= 1;
            mif.cb.write <= 0;
            mif.cb.address <= src.address;
            @(mif.cb);
            @(mif.cb);
            t = src.copy();
            t.data_out = mif.cb.data_out;
            mon_queue.push_back(t);
        end
        @(mif.cb);
        mif.cb.read <= 0;
    endtask

    // Checker
    task checker();
        Transaction tr;
        for (int i = 0; i < trans_n; i++) begin
            wait(mon_queue.size() > 0);
            tr = mon_queue.pop_front();
            tr.check();
            tr.print_data_out();
        end
        Transaction::print_error();
    endtask

    initial begin
        fork
            generator();
            driver();
            monitor();
            checker();
        join
        $finish;
    end

endprogram
