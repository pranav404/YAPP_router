module tb_top(
);
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import yapp_pkg::*;
    `include "router_tb.sv"
    `include "router_test_lib.sv"
    hw_top hw_top_inst();



    initial begin
        yapp_vif_config::set(null,"uvm_test_top.base_test_tb.router_tb_env.yapp_env_agent.*","vif",hw_top_inst.in0);
        run_test("base_test");
    end
endmodule