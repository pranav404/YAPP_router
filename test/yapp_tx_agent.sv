class yapp_tx_agent extends uvm_agent;

    yapp_tx_driver driver;
    yapp_tx_monitor monitor;
    yapp_tx_sequencer sequencer;

    `uvm_component_utils_begin(yapp_tx_agent)
        `uvm_field_object(driver,UVM_ALL_ON)
        `uvm_field_object(monitor,UVM_ALL_ON)
        `uvm_field_object(sequencer,UVM_ALL_ON)
        `uvm_field_enum(uvm_active_passive_enum,is_active,UVM_ALL_ON)
    `uvm_component_utils_end
    function new(string name = "yapp_tx_agent", uvm_component parent);
        super.new(name,parent);
    endfunction //new()

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(is_active == UVM_ACTIVE) begin
            driver = yapp_tx_driver::type_id::create("yapp_tx_agent_driver",this);
            sequencer = yapp_tx_sequencer::type_id::create("yapp_tx_agent_sequencer",this);
            //driver = new("yapp_tx_agent_driver",this);
            //sequencer = new("yapp_tx_agent_sequencer",this);
        end
        monitor = yapp_tx_monitor::type_id::create("yapp_tx_agent_monitor",this);
        //monitor = new("yapp_tx_agent_monitor",this);
        `uvm_info(get_type_name(),"Agent built successfully",UVM_LOW)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if(is_active == UVM_ACTIVE)
            driver.seq_item_port.connect(sequencer.seq_item_export);
        `uvm_info(get_type_name(),"Agent connected succesfully",UVM_LOW)

    endfunction
endclass //yapp_tx_agent extends uvm_agent