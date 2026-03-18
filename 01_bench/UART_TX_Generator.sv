class Generator;
mailbox drv_mbx;
mailbox ref_mbx;
event drv_done;
int loop = 20;

localparam NUM_TYPES =4;
//-------------------
  rand int tx_type;
  int tx_type_queue [$];

  constraint type_dist_c {
        tx_type dist {0:=3, 1:=1, 2:=1, 3:=1}; 
  };

task run();
  UART_TX_base item;
  for (int i =0; i< NUM_TYPES;i++) begin
    tx_type_queue.push_back(i);
    end 
  shuffle_queue(tx_type_queue);

  for (int k =0;k <loop;k++) begin 
    if (tx_type_queue.size() != 0) begin 
      tx_type = tx_type_queue.pop_front();
    end else begin 
      void'(this.randomize());
    end 

    case(tx_type) // cần xem lại cách khai báo item new
    0: begin
        UART_TX_normal tmp = new();
        item = tmp;
    end
    1: begin
        UART_TX_wr_en tmp = new();
        item = tmp;
    end
    2: begin
        UART_TX_edge_case tmp = new();
        item = tmp;
    end
    3: begin 
        UART_TX_reset tmp = new();
        item = tmp;
    end

    endcase 

    
	void'(item.randomize());
    void'(item.random_rx());
    drv_mbx.put(item);
    ref_mbx.put(item);
     $display("[%0t] [GENERATOR] Completed sending transactions %0d type %0s", $time, k+1, get_name(tx_type));
    @(drv_done);
    end
    endtask

  function void shuffle_queue( ref int q[$]);
    int n = q.size();
    int temp;
    int idx;
    for (int i = n-1; i > 0; i--) begin
        idx = $urandom_range(0, i);
        temp = q[i];
        q[i] = q[idx];
        q[idx] = temp;
    end
endfunction


  function string get_name(int tx_type);
    case(tx_type)
        0: return "normal";
        1: return "wr_en";
        2: return "edge_case";
        3: return "reset" ;
    endcase
endfunction
endclass