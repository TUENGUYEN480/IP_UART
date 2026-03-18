
 interface UART_if();
    logic rst;
    logic rd_uart;
    logic wr_uart;
    logic rx;
    logic tx_full;
    logic rx_empty;
    logic tx;
    logic rx_full;
    logic [7:0] w_data;
    logic [7:0] r_data;


    modport DUT_side (
        input rst,rd_uart,wr_uart,rx,w_data,
        output tx_full,tx,rx_empty,rx_full,r_data
    );

    modport TB_side (
        output rst, rd_uart, wr_uart, rx, w_data,
        input  tx, tx_full, rx_empty, rx_full, r_data
    );
endinterface


interface clk_if();
    logic tb_clk;

    initial tb_clk <= 0;

    always #10 tb_clk = ~tb_clk;
endinterface