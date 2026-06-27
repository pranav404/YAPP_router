class base_test extends uvm_test;
    router_tb tb;
    `uvm_component_utils(base_test)
        function new(string name = "base_test", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        
        `uvm_info("MSG: base_test","successfully completed build_phase: base_test",UVM_HIGH)
        super.build_phase(phase);
        
        tb = router_tb::type_id::create("base_test_tb",this);
        //tb = new("base_test_tb", this);
        uvm_config_int::set(this,"*","recording_detail",1);
        
    endfunction
    function void check_phase(uvm_phase phase);
        super.check_phase(phase);
        check_config_usage();
    endfunction
    function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        uvm_top.print_topology();
    endfunction

    task run_phase(uvm_phase phase);
        uvm_objection obj = phase.get_objection();
        obj.set_drain_time(this,200ns);
        super.run_phase(phase);
    endtask
endclass //base_test extends uvm_test


class short_packet_test extends base_test;
    `uvm_component_utils(short_packet_test)
    function new(string name = "short_packet_test", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        yapp_packet::type_id::set_type_override(short_yapp_packet::get_type());
        uvm_config_wrapper::set(this, "base_test_tb.YAPP_env.yapp_env_agent.yapp_tx_agent_sequencer.run_phase","default_sequence",yapp_5_packets::type_id::get());
        super.build_phase(phase);
        
    endfunction
endclass //short_packet_test extends base_test


class set_config_test extends base_test;
    `uvm_component_utils(set_config_test)
    function new(string name = "set_config_test", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        uvm_config_int::set(this,"base_test_tb.router_tb_env.yapp_env_agent","is_active",UVM_PASSIVE);
        super.build_phase(phase);

    endfunction
endclass //set_config_test extends base_test


class exhaustive_test extends base_test;
    `uvm_component_utils(exhaustive_test);
    function new(string name = "exhaustive_test", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        uvm_config_wrapper::set(this, "base_test_tb.router_tb_env.yapp_env_agent.yapp_tx_agent_sequencer.run_phase","default_sequence",yapp_exhaustive_seq::type_id::get());
        super.build_phase(phase);
    endfunction
endclass //exhaustive_test extends base_test

class prim_dut_test extends base_test;
    `uvm_component_utils(prim_dut_test)
    function new(string name = "prim_dut_test",uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void  build_phase(uvm_phase phase);
        uvm_config_wrapper::set(this,"base_test_tb.router_tb_env.yapp_env_agent.yapp_tx_agent_sequencer.run_phase","default_sequence",yapp_012_seq::type_id::get());
        super.build_phase(phase);
    endfunction
endclass //prim_dut_test extends base_test


class simple_test extends base_test;
    `uvm_component_utils(simple_test)
    function new(string name = "simple_test", uvm_component parent);
        super.new(name,parent);
    endfunction //new()


    function void build_phase(uvm_phase phase);
        yapp_packet::type_id::set_type_override(short_yapp_packet::get_type());
        
        uvm_config_wrapper::set(this,"base_test_tb.chan?.rx_agent.sequencer.run_phase","default_sequence",channel_rx_resp_seq::type_id::get());
        uvm_config_wrapper::set(this,"base_test_tb.clock_reset.agent.sequencer.run_phase","default_sequence",clk10_rst5_seq::type_id::get());
        uvm_config_wrapper::set(this,"base_test_tb.mcsequencer.run_phase","default_sequence",router_simple_mcseq::type_id::get());
        super.build_phase(phase);
    endfunction
endclass //simple_test extends base_test
