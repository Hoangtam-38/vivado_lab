`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/19/2026 03:27:38 PM
// Design Name: 
// Module Name: mul32_ip_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


import axi_vip_pkg::*;
import design_1_axi_vip_0_0_pkg::*;

module mul32_ip_tb();

    // Tin hieu clock & reset
    bit aclk    = 0;
    bit aresetn = 0;

    // Dia chi co so va offset 6 thanh ghi cua mul32_ip
    localparam xil_axi_ulong BASE_ADDR   = 32'hC000_0000;
    localparam xil_axi_ulong REG_A       = BASE_ADDR + 32'h00; // slv_reg0
    localparam xil_axi_ulong REG_B       = BASE_ADDR + 32'h04; // slv_reg1
    localparam xil_axi_ulong REG_CTRL    = BASE_ADDR + 32'h08; // slv_reg2 (bit 0 = START)
    localparam xil_axi_ulong REG_PROD_LO = BASE_ADDR + 32'h0C; // P[31:0]
    localparam xil_axi_ulong REG_PROD_HI = BASE_ADDR + 32'h10; // P[63:32]
    localparam xil_axi_ulong REG_STATUS  = BASE_ADDR + 32'h14; // bit 0 = DONE, bit 1 = BUSY

    xil_axi_prot_t prot = 0;
    xil_axi_resp_t resp;

    // Tao xung clock 100 MHz (chu ky 10 ns)
    always #5ns aclk = ~aclk;

    // Ket noi DUT
    design_1_wrapper DUT (
        .aclk_0    (aclk),
        .aresetn_0 (aresetn)
    );

    // Khai bao Master Agent
    design_1_axi_vip_0_0_mst_t master_agent;

    // Task thuc hien 1 phep nhan va tu dong doi chieu ket qua 64-bit
    task automatic test_mul32(input bit [31:0] a, input bit [31:0] b, input string case_name);
        bit [31:0] rd_lo, rd_hi, status;
        bit [63:0] hw_prod;
        bit [63:0] exp_prod;
        int        timeout;

        exp_prod = 64'(a) * 64'(b);

        // 1. Ghi A va B
        master_agent.AXI4LITE_WRITE_BURST(REG_A, prot, a, resp);
        master_agent.AXI4LITE_WRITE_BURST(REG_B, prot, b, resp);

        // 2. Xung START: 0 -> 1
        master_agent.AXI4LITE_WRITE_BURST(REG_CTRL, prot, 32'h0, resp);
        master_agent.AXI4LITE_WRITE_BURST(REG_CTRL, prot, 32'h1, resp);

        // 3. Poll co DONE (bit 0 cua REG_STATUS)
        timeout = 0;
        status  = 32'h0;
        while ((status[0] == 1'b0) && (timeout < 60)) begin
            #10ns;
            master_agent.AXI4LITE_READ_BURST(REG_STATUS, prot, status, resp);
            timeout++;
        end

        // 4. Doc ket qua 64-bit
        master_agent.AXI4LITE_READ_BURST(REG_PROD_LO, prot, rd_lo, resp);
        master_agent.AXI4LITE_READ_BURST(REG_PROD_HI, prot, rd_hi, resp);
        hw_prod = {rd_hi, rd_lo};

        // 5. Ha START ve 0 de dua FSM ve S_IDLE cho lan nhan tiep theo
        master_agent.AXI4LITE_WRITE_BURST(REG_CTRL, prot, 32'h0, resp);

        // 6. So sanh va in log
        if (timeout >= 60) begin
            $display("[FAIL] %s: TIMEOUT cho co DONE! A=0x%08h, B=0x%08h", case_name, a, b);
        end else if (hw_prod === exp_prod) begin
            $display("[PASS] %s: 0x%08h * 0x%08h = 0x%016h (polls=%0d)", case_name, a, b, hw_prod, timeout);
        end else begin
            $display("[FAIL] %s: A=0x%08h, B=0x%08h | HW=0x%016h != EXP=0x%016h", case_name, a, b, hw_prod, exp_prod);
        end
    endtask

    initial begin
        // Khoi tao agent AXI VIP
        master_agent = new("master vip agent", DUT.design_1_i.axi_vip_0.inst.IF);
        master_agent.set_agent_tag("Master VIP");
        master_agent.set_verbosity(0); // Doi thanh 400 neu muon xem chi tiet tung transaction AXI
        master_agent.start_master();

        // Reset he thong
        aresetn = 0;
        #200ns;   
        aresetn = 1;
        #30ns;

        $display("\n=== BAT DAU MO PHONG MUL32_IP (AXI4-LITE) ===");

        test_mul32(32'd0,           32'd123456,    "Case 1: Nhan voi 0");
        test_mul32(32'd1,           32'hABCD1234,  "Case 2: Nhan voi 1");
        test_mul32(32'd1000,        32'd2000,      "Case 3: So nho (32-bit)");
        test_mul32(32'h10000000,    32'd16,        "Case 4: Tran sang 64-bit");
        test_mul32(32'hFFFF_FFFF,   32'hFFFF_FFFF, "Case 5: Max 32-bit x Max 32-bit");
        test_mul32(32'h1234_5678,   32'h9ABC_DEF0, "Case 6: So ngau nhien");

        $display("=== KET THUC MO PHONG ===\n");
        #50ns;
        $finish;
    end

endmodule