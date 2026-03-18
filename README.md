# IP_UART

Repository chứa IP UART (TX) và testbench kèm theo.

Thư mục chính:

- `00_src/`: mã nguồn RTL
  - Baudrate_Generater.sv
  - FIFO_sync.sv
  - read_FIFO.sv
  - RX_UART.sv
  - TX_UART.sv
  - UART_top.sv
  - write_FIFO.sv

- `01_bench/`: testbench và driver
  - UART_TX_base.sv
  - UART_TX_Driver.sv
  - UART_TX_Environment.sv
  - UART_TX_Generator.sv
  - UART_TX_Interface.sv
  - UART_TX_Monitor.sv
  - UART_TX_Scoreboard.sv
  - UART_TX_Test.sv
  - UART_TX_Testbench_top.sv
  - UART_TX_testcase.sv


