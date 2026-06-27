/*-----------------------------------------------------------------
File name     : yapp_packet.sv
Description   : lab01_data YAPP UVC packet template file
Notes         : From the Cadence "SystemVerilog Advanced Verification with UVM" training
-------------------------------------------------------------------
Copyright Cadence Design Systems (c)2015
-----------------------------------------------------------------*/

// Define your enumerated type(s) here
typedef enum bit {BAD_PARITY, GOOD_PARITY  } parity_t;
class yapp_packet extends uvm_sequence_item;

// Follow the lab instructions to create the packet.
// Place the packet declarations in the following order:
rand bit [1:0] addr;
rand bit [5:0] length;
rand bit [7:0] payload [];
bit      [7:0] parity;
rand int packet_delay;
rand parity_t parity_type;

function new(string name = "yapp_packet");
super.new(name);
endfunction

constraint default_addr { addr != 2'b11; }
constraint default_length { length > 0; length < 64; }
constraint default_delay { packet_delay > 1; packet_delay < 20; }
constraint payload_size { length == payload.size(); }

constraint defualt_parity { parity_type dist { BAD_PARITY:=1, GOOD_PARITY := 5}; }

`uvm_object_utils_begin(yapp_packet)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(length,UVM_ALL_ON)
    `uvm_field_array_int(payload,UVM_ALL_ON);
    `uvm_field_int(parity, UVM_ALL_ON|UVM_BIN);
    `uvm_field_enum(parity_t, parity_type, UVM_ALL_ON)
    `uvm_field_int(packet_delay, UVM_ALL_ON | UVM_DEC | UVM_NOCOMPARE);
`uvm_object_utils_end

//calculating parity byte;
function bit [7:0] calc_parity();
    calc_parity = {length,addr};
    foreach (payload[i]) begin
        calc_parity = calc_parity ^ payload[i];
    end
endfunction

//setting parity
function void set_parity();
    parity = calc_parity();
    if(parity_type == BAD_PARITY) begin
        parity = parity << 1;
    end
endfunction

function void post_randomize();
    set_parity();
endfunction


endclass: yapp_packet


class short_yapp_packet extends yapp_packet;
    `uvm_object_utils(short_yapp_packet)
    function new(string name = "short_yapp_packet");
        super.new(name);
    endfunction //new()

    constraint default_length {length >0; length<21;}
    constraint default_addr {addr != 2'b11;}
endclass //short_packet extends yapp_packet