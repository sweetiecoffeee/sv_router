`ifndef INC_PACKET_SV
`define INC_PACKET_SV
class Packet;
	rand bit[3:0]	sa, da;
	rand logic[7:0]	payload[$];
	string name;
	
	constraint my_cons{
		sa inside {[0:15]};
		da inside {[0:15]};
		payload.size() inside {[2:4]};
	}

	extern function new(string name = "Packet");
	extern function bit compare(Packet pkt2cmp, ref string message);
	extern function void display(string prefix = "NOTE");
	extern function Packet copy();
endclass: Packet

//this function is written explicitly
function Packet::new(string name);
	this.name = name;
endfunction: new

function bit Packet::compare(Packet pkt2cmp, ref string message);
        if(payload.size() != pkt2cmp.payload.size()) begin
                message = "[ERROR] Size mismatch : payload, pkt2cmp.payload";
                message = {message, $sformatf("payload.size() = %0d, pkt2cmp.payload.size() = %0d\n", payload.size(), pkt2cmp.payload.size())};
                return 0;
        end
        if(payload == pkt2cmp.payload) begin
                message = "[SUCCESS] Data match : payload, pkt2cmp.payload";
                return 1;
        end else begin
                message = "[ERROR] Data mismatch : payload, pkt2cmp.payload";
                message = {message, $sformatf("payload.size() = %0d, pkt2cmp.payload.size() = %0d\n", payload.size(), pkt2cmp.payload.size())};
                return 0;
        end
endfunction: compare

function void Packet::display(string prefix = "NOTE");
  $display("[%s]%t %s sa = %0d, da = %0d", prefix, $realtime, name, sa, da);
  foreach(payload[i])
    $display("[%s]%t %s payload[%0d] = %0d", prefix, $realtime, name, i, payload[i]);
endfunction: display

function Packet Packet::copy();
  Packet pkt_copy = new();
  pkt_copy.sa = this.sa;
  pkt_copy.da = this.da;
  pkt_copy.payload = this.payload;
  return(pkt_copy);
endfunction: copy

`endif
