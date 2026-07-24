program automatic test(router_io.TB rtr_io);
  `include "Packet.sv"

  int run_for_n_packets = 0;      // number of packets to test
  bit[3:0] sa;                        // source address
  bit[3:0] da;                        // destination address
  logic[7:0] payload[$];              // expected packet data array
  logic[7:0] pkt2cmp_payload[$];

  Packet pkt2send = new();
  Packet pkt2cmp  = new();

  initial begin
    run_for_n_packets = 2000;
    reset();
    repeat(run_for_n_packets) begin
    	gen();
    	fork
    	        recv();
    	        send();
    	join
    	check();
    end
    repeat(10) @rtr_io.cb;
  end

  task reset();
    rtr_io.reset_n = 1'b0;
    rtr_io.cb.frame_n <= '1;
    rtr_io.cb.valid_n <= '1;
    repeat(2) @rtr_io.cb;
    rtr_io.cb.reset_n <= 1'b1;
    repeat(15) @rtr_io.cb;
  endtask: reset

  task gen();
    static int pkts_generated = 0;

    pkt2send.name = $sformatf("Packet[%0d]", pkts_generated++);
    if(!pkt2send.randomize()) begin
	    $display("\n%m[ERROR]%t Randomization Failure!", $realtime);
	    $finish;
    end
    sa = pkt2send.sa;
    da = pkt2send.da;
    payload = pkt2send.payload;
  endtask: gen

  task send();
    send_addrs();
    send_pad();
    send_payload();
  endtask: send

  task send_addrs();
    rtr_io.cb.frame_n[sa] <= 1'b0; //start of packet
    for(int i=0; i<4; i++) begin
      rtr_io.cb.din[sa] <= da[i]; //i'th bit of da
      @rtr_io.cb;
    end
  endtask: send_addrs

  task send_pad();
    rtr_io.cb.frame_n[sa] <= 1'b0;
    rtr_io.cb.din[sa] <= 1'b1;
    rtr_io.cb.valid_n[sa] <= 1'b1;
    repeat(5) @rtr_io.cb;
  endtask: send_pad

  task send_payload();
    foreach(payload[index])
      for(int i=0; i<8; i++) begin
        rtr_io.cb.din[sa] <= payload[index][i];
      rtr_io.cb.valid_n[sa] <= 1'b0; //driving a valid bit
      rtr_io.cb.frame_n[sa] <= ((i == 7) && (index == (payload.size() - 1)));
      @rtr_io.cb;
      end
    rtr_io.cb.valid_n[sa] <= 1'b1;
  endtask: send_payload

  task recv();
	static int pkt_cnt = 0;
	get_payload();
	
	pkt2cmp.sa = sa; //my code
	pkt2cmp.da = da;
	pkt2cmp.payload = pkt2cmp_payload;
	pkt2cmp.name = $sformatf("rcvdPacket[%0d]", pkt_cnt++);
  endtask: recv

  task get_payload();
	pkt2cmp_payload.delete();
	
	//fork begin, end join are just enclosing. separate for naming.
	fork
       	begin:	wd_timer_fork
		fork:		frameo_wd_timer
		begin
			wait (rtr_io.cb.frameo_n[da] !==1'b0);
			@(rtr_io.cb iff(rtr_io.cb.frameo_n[da] ===1'b0));
		end
		begin
 			repeat(1000) @(rtr_io.cb);
			$display("\n%m\n[ERROR]%t Frame signal timed out!\n", $realtime);
			$finish;	
		end
		join_any:	frameo_wd_timer
		disable fork;
	end:	wd_timer_fork
	join

	forever begin
		logic[7:0] datum;
		for (int i=0; i<8; i=i) begin
			if(!rtr_io.cb.valido_n[da])
				datum[i++] = rtr_io.cb.dout[da];
			if(rtr_io.cb.frameo_n[da])
				if(i==8) begin
					pkt2cmp_payload.push_back(datum);
					return;		//finish task
				end
				else begin
					$display("\n%m\n[ERROR]%t Payload is not byte aligned!\n", $realtime);
					$finish;
				end
			@rtr_io.cb;
		end
		pkt2cmp_payload.push_back(datum);
	end
  endtask: get_payload

  function void check();
	  string message;
	  static int pkts_checked = 0;

	  if(pkt2send.compare(pkt2cmp, message)) $display("[NOTE]%t Packet #%0d %s", $realtime, pkts_checked++, message);
	  else begin
		  $display("\n%m\n[ERROR]%t Packet #%0d %s", $realtime, pkts_checked, message);
		  pkt2send.display("ERROR");
		  pkt2cmp.display("ERROR");
		  $finish;
	  end
  endfunction: check

endprogram: test
