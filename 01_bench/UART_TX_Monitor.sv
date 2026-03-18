class Monitor;
    mailbox scb_mbx;
    virtual clk_if m_clk_vif;
    virtual UART_if m_UART_vif;
     int bit_time_cycles = 5208; // 9600 baud , 50 MHz
     local int half_bit_time_cycles = bit_time_cycles /2 ;
    task run();
        $display ("T=%0t [Monitor] starting ...", $time);
        forever begin
            UART_TX_base m_pkt = new();
            @(m_UART_vif.tx =0);
            repeat(half_bit_time_cycles-1)@(posedge m_clk_vif.tb_clk);
            m_pkt.data_out[0] = m_UART_vif.tx;
            $display ("T=%0t [Monitor] TX: %0b", $time ,m_pkt.data_out[0] );
            for (int i =1 ; i<11 ;i++) begin
            repeat(bit_time_cycles-1)@(posedge m_clk_vif.tb_clk);
                m_pkt.data_out[i] = m_UART_vif.tx ;
                $display ("T=%0t [Monitor] TX: %0b", $time ,m_pkt.data_out[i]);
            end
                scb_mbx.put(m_pkt);
            end
    endtask
endclass