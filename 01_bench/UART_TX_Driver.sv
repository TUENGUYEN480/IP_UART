class Driver ;
mailbox drv_mbx;
event drv_done;
virtual clk_if m_clk_vif;
virtual UART_if m_UART_vif ;
          int frame_time_cycles = 57287; // 9600 baud , 50 MHz
          local int frame_half_time_cycles = frame_time_cycles / 2;
 task run();
        $display("T=%0t [Driver] starting ...", $time);
        forever begin
          UART_TX_base item = new();
            drv_mbx.get(item); // Nhận transaction từ generator
            item.print_driver("Driver");     // CÓ SỬA
            //  reset 
            @(posedge m_clk_vif.tb_clk);
            if (item.reset_on == 1) begin
             $display("T=%0t [Driver] gui tin hieu reset", $time);
             m_UART_vif.rst <= 1;
             repeat(frame_half_time_cycles-1)@(posedge m_clk_vif.tb_clk);
              m_UART_vif.rst <= 0;
              @(posedge m_clk_vif.tb_clk);
             m_UART_vif.rst <= 1;
             end else begin 
              m_UART_vif.rst <= item.rst;
            // WR_en 
              @(posedge m_clk_vif.tb_clk);
                if (item.wr_en_on == 1) begin
                  $display("T=%0t [Driver] gui tin hieu khong cho phep truyen", $time);
                  m_UART_vif.wr_en <= 0;
                  repeat(frame_time_cycles -1) @(posedge m_clk_vif.tb_clk);
                end else begin
                  m_UART_vif.wr_en <= 1;
                  $display("T=%0t [Driver] %b", $time, item.data_in); 
                  repeat(frame_time_cycles -1) @(posedge m_clk_vif.tb_clk);
                end
              end
            ->drv_done;         
  end
  endtask

endclass