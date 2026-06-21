class router_tb extends uvm_env;
    yapp_env env;
    `uvm_component_utils_begin(router_tb)
        `uvm_field_object(env)
    `uvm_component_utils_end

    function new(string name = "router_tb", uvm_component parent);
        super.new(name,parent);
    endfunction //new()
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        //env = new("router_tb_env",this);
        env = yapp_env::type_id::create("router_tb_env",this);
        `uvm_info("MSG","TB build phase executed.",UVM_HIGH)
    endfunction
endclass //router_tb extends uvm_env