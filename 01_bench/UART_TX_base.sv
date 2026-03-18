class UART_TX_base; // kiểm tra truyền 1 hay nhiều bit và rst liên tiếp không lỗi

    rand bit [7:0] data_in;
    randc bit parity;
    rand bit reset_on ;
    rand bit wr_en_on;
    bit wr_en =1;
    bit rst = 1;
    bit tx;
    bit [10:0]data_out;


 // Tính parity 
    function bit calc_parity(bit [7:0] data);
        return ^data;
    endfunction
    
    // Debug print
      function void print_driver(string tag="");
    $display("T=%0t %s data_in=%08b (Gửi) |  parity=%0b",
                $time, tag, data_in, parity);
    endfunction
endclass
