class UART_TX_normal extends  UART_TX_base; // kiểm tra truyền 1 


 constraint uart_parity_c {
        parity == calc_parity(data_in);
    }
 constraint reset_on_c {
        reset_on == 0;
 }
endclass

class UART_TX_wr_en extends  UART_TX_base; // kiểm tra truyền sai bit stop


 constraint uart_parity_c {
        parity == calc_parity(data_in);
    }
     constraint reset_on_c {
        reset_on == 0;
 }
endclass

class UART_TX_edge_case extends  UART_TX_base; // kiểm tra truyền biên

 constraint uart_parity_c {
        parity == calc_parity(data_in);
    }
 constraint data_in_c { 
        data_in dist {  8'h00 := 1 ,[8'h01:8'hFE]:=0 , 8'hFF := 2};
    }
     constraint reset_on_c {
        reset_on == 0;
 }
endclass
class UART_TX_reset extends  UART_TX_base; // kiểm tra truyền 1 


 constraint uart_parity_c {
        parity == calc_parity(data_in);
    }
 constraint reset_on_c {
        reset_on == 1;
 }
endclass


