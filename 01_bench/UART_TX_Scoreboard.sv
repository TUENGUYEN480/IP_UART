class Scoreboard;
 mailbox scb_mbx;
 mailbox ref_mbx;
 int check_error = 0;
    task run();
        forever begin 
            UART_TX_base item;
            UART_TX_base ref_item;
            scb_mbx.get(item);
            ref_mbx.get(ref_item);
            
            // Sửa lại phép so sánh:
            if (item.data_out[0] == 0) $display("T= %0t [Scoreboard] bit Start sai", $time);
            for (int i = 1 ; i < 9 ;i++) begin 
                if (item.data_out[i] != ref_item.data_in[i]) check_error = check_error +1;
                end
                if (check_error !=0) begin
                      $display("T= %0t [Scoreboard] TX hoạt động sai", $time);
                end else begin
                    if (item.data_out[10]==0)
                    $display("T= %0t [Scoreboard] TX hoạt động đúng: data_in= %08b ,data_out = %08b", $time, ref_item.data_in,item.data_out);
                    else ("T= %0t [Scoreboard] bit Stop hoạt động sai", $time); 
                end 
                check_error = 0;
    endtask 
endclass