program automatic test(router_io.TB rtr_io);
  int run_for_n_packets = 0;      // number of packets to test
  bit[3:0] sa;                        // source address
  bit[3:0] da;                        // destination address
  logic[7:0] payload[$];              // expected packet data array
  logic[7:0] pkt2cmp_payload[$];

  initial begin

    //Lab 3 - Task 6, Step 2
    //
    //Send 2000 packets

    //ToDo Caution!! Do only in Task 6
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

    //Lab 3 - Task 6, Step 1
    //
    //Randomly generate sa and da

    //ToDo Caution!! Do only in Task 6
    sa = $urandom;
    da = $urandom;
    payload.delete(); //clear previous data
    repeat($urandom_range(4,2))
      payload.push_back($urandom);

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
	get_payload();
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

  function bit compare(ref string message);
	  if(payload.size() != pkt2cmp_payload.size()) begin
		  message = "[ERROR] Size mismatch : payload, pkt2cmp_payload";
		  message = {message, $sformatf("payload.size() = %0d, pkt2cmp_payload.size() = %0d\n", payload.size(), pkt2cmp_payload.size())};
		  return 0;
	  end
	  if(payload == pkt2cmp_payload) begin
		  message = "[SUCCESS] Data match : payload, pkt2cmp_payload";
		  return 1;
	  end else begin
		  message = "[ERROR] Data mismatch : payload, pkt2cmp_payload";
		  message = {message, $sformatf("payload.size() = %0d, pkt2cmp_payload.size() = %0d\n", payload.size(), pkt2cmp_payload.size())};
		  return 0;
	  end
  endfunction: compare

  function void check();
	  string message;
	  static int pkts_checked = 0;

	  if(compare(message)) $display("[NOTE]%t Packet #%0d %s", $realtime, pkts_checked++, message);
	  else begin
		  $display("\n%m\n[ERROR]%t Packet #%0d %s\n", $realtime, pkts_checked, message);
		  $finish;
	  end
  endfunction: check

endprogram: test
