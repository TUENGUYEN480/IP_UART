class Test;
Environment e0;
mailbox drv_mbx;


    function new();
        drv_mbx = new();
        e0 = new;
    endfunction
    task run();
        e0.drv_mbx = drv_mbx;  
        e0.run();
    endtask

endclass 
