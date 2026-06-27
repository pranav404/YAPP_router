module tb_top(
);
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import hbus_pkg::*;
    import clock_and_reset_pkg::*;
    import channel_pkg::*;
    import yapp_pkg::*;

    `include "router_mcsequencer.sv"
    `include "router_mcseqs_lib.sv"   
    `include "router_tb.sv"
    `include "router_test_lib.sv"

    hw_top hw_top_inst();



    initial begin
        yapp_vif_config::set(null,"uvm_test_top.base_test_tb.YAPP_env.yapp_env_agent.*","vif",hw_top_inst.in0);
        hbus_vif_config::set(null, "*.base_test_tb.hbus.*", "vif", hw_top_inst.hin0);
        channel_vif_config::set(null, "*.base_test_tb.chan0.*", "vif", hw_top_inst.chin0);
        channel_vif_config::set(null, "*.base_test_tb.chan1.*", "vif", hw_top_inst.chin1);
        channel_vif_config::set(null, "*.base_test_tb.chan2.*", "vif", hw_top_inst.chin2);
        clock_and_reset_vif_config::set(null, "*.base_test_tb.clock_reset.*", "vif", hw_top_inst.cin0);
        run_test("base_test");
    end
endmodule