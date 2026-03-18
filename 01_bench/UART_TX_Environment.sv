class Environment;
  Generator 		g0; 			// Generate transactions
  Driver 			d0; 			// Driver to design
  Monitor 			m0; 			// Monitor from design
  Scoreboard 		s0; 			// Scoreboard connected to monitor
  mailbox 			scb_mbx; 		// Top level mailbox for SCB <-> MON
  virtual clk_if    m_clk_vif;
  virtual UART_if   m_UART_vif;
  event             drv_done;
  mailbox           drv_mbx;
  mailbox           ref_mbx;

    function new();
      d0 = new;
      m0 = new;
      s0 = new;
      g0 = new;
      scb_mbx = new();
      drv_mbx = new();
      ref_mbx = new();
    endfunction

    virtual task run();
    
    d0.m_UART_vif = m_UART_vif;
    m0.m_UART_vif = m_UART_vif;
    d0.m_clk_vif  = m_clk_vif;
    m0.m_clk_vif  = m_clk_vif;

    d0.drv_mbx = drv_mbx;
    g0.drv_mbx = drv_mbx;
    m0.scb_mbx = scb_mbx;
    s0.scb_mbx = scb_mbx;
    g0.ref_mbx = ref_mbx; 
    s0.ref_mbx = ref_mbx; 
    
    d0.drv_done = drv_done;
    g0.drv_done = drv_done;
    fork
    	s0.run();
		  d0.run();
    	m0.run();
      g0.run();
    join_any
  endtask
endclass