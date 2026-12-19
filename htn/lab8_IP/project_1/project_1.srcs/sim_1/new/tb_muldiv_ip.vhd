----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/15/2026 07:28:34 PM
-- Design Name: 
-- Module Name: tb_muldiv_ip - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_muldiv_ip is
--  Port ( );
end tb_muldiv_ip;

architecture Behavioral of tb_muldiv_ip is
    constant CLK_PERIOD : time := 10 ns;

    signal aclk         : std_logic := '0';
    signal aresetn      : std_logic := '0';
    signal prot         : std_logic_vector(2 downto 0)  := "000";
    signal operand_a    : std_logic_vector(31 downto 0) := std_logic_vector(to_signed(100000, 32));
    signal operand_b    : std_logic_vector(31 downto 0) := std_logic_vector(to_signed(50000, 32));
    signal mul_low      : std_logic_vector(31 downto 0) := (others => '0');
    signal mul_high     : std_logic_vector(31 downto 0) := (others => '0');
    signal div_q        : std_logic_vector(31 downto 0) := (others => '0');
    signal div_r        : std_logic_vector(31 downto 0) := (others => '0');
    signal err_flag     : std_logic_vector(31 downto 0) := (others => '0');

    -- Bus AXI4-Lite (awaddr va araddr rong 5 bit do IP co 6 thanh ghi)
    signal s00_axi_awaddr  : std_logic_vector(4 downto 0)  := (others => '0');
    signal s00_axi_awvalid : std_logic := '0';
    signal s00_axi_awready : std_logic;
    signal s00_axi_wdata   : std_logic_vector(31 downto 0) := (others => '0');
    signal s00_axi_wstrb   : std_logic_vector(3 downto 0)  := (others => '0');
    signal s00_axi_wvalid  : std_logic := '0';
    signal s00_axi_wready  : std_logic;
    signal s00_axi_bresp   : std_logic_vector(1 downto 0);
    signal s00_axi_bvalid  : std_logic;
    signal s00_axi_bready  : std_logic := '0';
    signal s00_axi_araddr  : std_logic_vector(4 downto 0)  := (others => '0');
    signal s00_axi_arvalid : std_logic := '0';
    signal s00_axi_arready : std_logic;
    signal s00_axi_rdata   : std_logic_vector(31 downto 0);
    signal s00_axi_rresp   : std_logic_vector(1 downto 0);
    signal s00_axi_rvalid  : std_logic;
    signal s00_axi_rready  : std_logic := '0';
begin

    DUT: entity work.muldiv_ip_v1_0
        port map (
            s00_axi_aclk    => aclk,
            s00_axi_aresetn => aresetn,
            s00_axi_awaddr  => s00_axi_awaddr,
            s00_axi_awprot  => prot,
            s00_axi_awvalid => s00_axi_awvalid,
            s00_axi_awready => s00_axi_awready,
            s00_axi_wdata   => s00_axi_wdata,
            s00_axi_wstrb   => s00_axi_wstrb,
            s00_axi_wvalid  => s00_axi_wvalid,
            s00_axi_wready  => s00_axi_wready,
            s00_axi_bresp   => s00_axi_bresp,
            s00_axi_bvalid  => s00_axi_bvalid,
            s00_axi_bready  => s00_axi_bready,
            s00_axi_araddr  => s00_axi_araddr,
            s00_axi_arprot  => prot,
            s00_axi_arvalid => s00_axi_arvalid,
            s00_axi_arready => s00_axi_arready,
            s00_axi_rdata   => s00_axi_rdata,
            s00_axi_rresp   => s00_axi_rresp,
            s00_axi_rvalid  => s00_axi_rvalid,
            s00_axi_rready  => s00_axi_rready
        );

    aclk <= not aclk after CLK_PERIOD / 2;

    stim_proc: process
        procedure axi_write (constant addr : in std_logic_vector(4 downto 0);
                             constant data : in std_logic_vector(31 downto 0)) is
        begin
            wait until rising_edge(aclk);
            s00_axi_awaddr  <= addr;
            s00_axi_awvalid <= '1';
            s00_axi_wdata   <= data;
            s00_axi_wstrb   <= "1111";
            s00_axi_wvalid  <= '1';
            s00_axi_bready  <= '1';
            loop
                wait until rising_edge(aclk);
                if s00_axi_awready = '1' then s00_axi_awvalid <= '0'; end if;
                if s00_axi_wready  = '1' then s00_axi_wvalid  <= '0'; end if;
                exit when (s00_axi_awvalid = '0' and s00_axi_wvalid = '0');
            end loop;
            if s00_axi_bvalid /= '1' then
                wait until rising_edge(aclk) and s00_axi_bvalid = '1';
            end if;
            wait until rising_edge(aclk);
            s00_axi_bready <= '0';
        end procedure;

        procedure axi_read (constant addr : in  std_logic_vector(4 downto 0);
                            signal   data : out std_logic_vector(31 downto 0)) is
        begin
            wait until rising_edge(aclk);
            s00_axi_araddr  <= addr;
            s00_axi_arvalid <= '1';
            s00_axi_rready  <= '1';
            wait until rising_edge(aclk) and s00_axi_arready = '1';
            s00_axi_arvalid <= '0';
            if s00_axi_rvalid /= '1' then
                wait until rising_edge(aclk) and s00_axi_rvalid = '1';
            end if;
            data <= s00_axi_rdata;
            wait until rising_edge(aclk);
            s00_axi_rready <= '0';
        end procedure;
    begin
        aresetn <= '0';
        wait for 50 ns;
        wait until rising_edge(aclk);
        aresetn <= '1';
        wait for 20 ns;

        -- 1. Test phep NHAN so lon vuot 32-bit: 100000 * 50000 = 5,000,000,000 (0x00000001_2A05F200)
        axi_write("00000", operand_a);  -- reg0 (0x00): 100000
        axi_write("00100", operand_b);  -- reg1 (0x04): 50000
        axi_write("01000", x"00000000"); -- reg2 (0x08): 0 (NHAN)
        axi_read("01100", mul_low);     -- reg3 (0x0C): 0x2A05F200
        axi_read("10000", mul_high);    -- reg4 (0x10): 0x00000001
        wait for 20 ns;

        -- 2. Test phep CHIA co du: 157 / 10 -> Thuong = 15, Du = 7
        axi_write("00000", std_logic_vector(to_signed(157, 32)));
        axi_write("00100", std_logic_vector(to_signed(10, 32)));
        axi_write("01000", x"00000001"); -- reg2 (0x08): 1 (CHIA)
        axi_read("01100", div_q);       -- reg3 (0x0C): 15
        axi_read("10000", div_r);       -- reg4 (0x10): 7
        wait for 20 ns;

        -- 3. Test bao loi CHIA CHO 0 (B = 0)
        axi_write("00100", x"00000000");
        axi_read("10100", err_flag);    -- reg5 (0x14): bit 0 = 1
        wait for 20 ns;

        assert (mul_high = x"00000001" and mul_low = x"2A05F200" and
                to_integer(signed(div_q)) = 15 and to_integer(signed(div_r)) = 7 and
                err_flag(0) = '1')
            report "TEST FAILED: Ket qua nhan/chia sai!" severity failure;

        report "TEST SUCCEEDED: Nhan 64-bit, Chia lay du va Co DIV0 deu chinh xac!" severity note;
        wait;
    end process;
end Behavioral;
