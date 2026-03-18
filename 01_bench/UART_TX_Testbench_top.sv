

module Testbench_top;
    clk_if    m_clk_if();
    UART_if   m_UART_if();
    int bit_time_cycles = 325; 
    UART_top u0 (
        .clk      (m_clk_if.tb_clk),
        .rst      (m_UART_if.rst),
        .rd_uart  (m_UART_if.rd_uart),
        .wr_uart  (m_UART_if.wr_uart),
        .rx       (m_UART_if.rx),
        .w_data   (m_UART_if.w_data),
        .tx_full  (m_UART_if.tx_full),
        .rx_empty (m_UART_if.rx_empty),
        .tx       (m_UART_if.tx),
        .rx_full  (m_UART_if.rx_full),
        .r_data   (m_UART_if.r_data)
    );
 initial begin
    $shm_open("waves.shm");
    $shm_probe("ASM");
  end

initial begin
   m_UART_if.rst = 0;
   m_UART_if.rd_uart = 0;
   m_UART_if.rx =1;
    #10; // giữ reset 1 chu kỳ clock
    m_UART_if.rst = 1;
end

    initial begin
       Test t0 = new();
        t0.e0.m_UART_vif = m_UART_if;
        t0.e0.m_clk_vif = m_clk_if;
        t0.run();
  #1000000 $finish;
    end
endmodule
