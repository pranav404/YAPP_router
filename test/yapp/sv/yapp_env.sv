class yapp_env extends uvm_env;
    yapp_tx_agent agent;
    `uvm_component_utils(yapp_env)
    
    function new(string name = "yapp_env", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agent = yapp_tx_agent::type_id::create("yapp_env_agent",this);
        //agent = new("yapp_env_agent",this);
    endfunction
endclass //yapp_env extends uvm_env