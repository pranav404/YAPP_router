class router_simple_mcseq extends uvm_sequence;
    `uvm_object_utils(router_simple_mcseq)
    `uvm_declare_p_sequencer(router_mcsequencer)

    yapp_012_seq y012seq;
    
    //HBUS seq
    hbus_small_packet_seq hbus_small_pkt;
    hbus_set_default_regs_seq hbus_def;
    hbus_read_max_pkt_seq hbus_rd_mxpkt;


    function new(string name = "router_simple_mcseq");
        super.new(name);
    endfunction //new()

    task pre_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.raise_objection(this, get_type_name());
      `uvm_info(get_type_name(), "raise objection", UVM_MEDIUM)
    end
    endtask : pre_body

    task post_body();
    uvm_phase phase;
    `ifdef UVM_VERSION_1_2
      // in UVM1.2, get starting phase from method
      phase = get_starting_phase();
    `else
      phase = starting_phase;
    `endif
    if (phase != null) begin
      phase.drop_objection(this, get_type_name());
      `uvm_info(get_type_name(), "drop objection", UVM_MEDIUM)
    end
    endtask : post_body


    virtual task print_message(string msg);
        `uvm_info(get_type_name(),msg,UVM_LOW)
    endtask


    virtual task body();
        print_message("Setting max packet length 20");
        `uvm_do_on(hbus_small_pkt, p_sequencer.hbus_seqr)
        `uvm_do_on(hbus_rd_mxpkt, p_sequencer.hbus_seqr)
        print_message($sformatf("MAX packet size: %d\n",hbus_rd_mxpkt.max_pkt_reg));
        `uvm_do_on(y012seq, p_sequencer.yapp_seqr)
        `uvm_do_on(y012seq, p_sequencer.yapp_seqr)
        print_message("Setting max packet length 64");
        `uvm_do_on(hbus_def,p_sequencer.hbus_seqr)
        print_message($sformatf("MAX packet size: %d\n",hbus_rd_mxpkt.max_pkt_reg));
        `uvm_do_on(y012seq, p_sequencer.yapp_seqr)
        `uvm_do_on(y012seq, p_sequencer.yapp_seqr)

    endtask
endclass //router_simple_mcseq extends uvm_sequence