----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/15/2026 06:04:37 PM
-- Design Name: 
-- Module Name: tb_addsub_ip - Behavioral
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

entity tb_addsub_ip is
--  Port ( );
end tb_addsub_ip;

architecture Behavioral of tb_addsub_ip is
    constant CLK_PERIOD : time := 10 ns; -- 100 MHz

    -- Tin hieu hien thi tren Waveform
    signal aclk         : std_logic := '0';
    signal aresetn      : std_logic := '0';
    signal prot         : std_logic_vector(2 downto 0)  := "000";
    signal operand_a    : std_logic_vector(31 downto 0) := std_logic_vector(to_signed(150, 32));
    signal operand_b    : std_logic_vector(31 downto 0) := std_logic_vector(to_signed(50, 32));
    signal res_add      : std_logic_vector(31 downto 0) := (others => '0');
    signal res_sub      : std_logic_vector(31 downto 0) := (others => '0');
    signal res_sub_neg  : std_logic_vector(31 downto 0) := (others => '0');
    signal resp         : std_logic_vector(1 downto 0)  := "00";

    -- Tin hieu bus AXI4-Lite ket noi DUT
    signal s00_axi_awaddr  : std_logic_vector(3 downto 0)  := (others => '0');
    signal s00_axi_awvalid : std_logic := '0';
    signal s00_axi_awready : std_logic;
    signal s00_axi_wdata   : std_logic_vector(31 downto 0) := (others => '0');
    signal s00_axi_wstrb   : std_logic_vector(3 downto 0)  := (others => '0');
    signal s00_axi_wvalid  : std_logic := '0';
    signal s00_axi_wready  : std_logic;
    signal s00_axi_bresp   : std_logic_vector(1 downto 0);
    signal s00_axi_bvalid  : std_logic;
    signal s00_axi_bready  : std_logic := '0';
    signal s00_axi_araddr  : std_logic_vector(3 downto 0)  := (others => '0');
    signal s00_axi_arvalid : std_logic := '0';
    signal s00_axi_arready : std_logic;
    signal s00_axi_rdata   : std_logic_vector(31 downto 0);
    signal s00_axi_rresp   : std_logic_vector(1 downto 0);
    signal s00_axi_rvalid  : std_logic;
    signal s00_axi_rready  : std_logic := '0';
begin

    DUT: entity work.addsub_ip_v1_0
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
        procedure axi_write (constant addr : in std_logic_vector(3 downto 0);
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
            resp <= s00_axi_bresp;
            wait until rising_edge(aclk);
            s00_axi_bready <= '0';
        end procedure;

        procedure axi_read (constant addr : in  std_logic_vector(3 downto 0);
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
            resp <= s00_axi_rresp;
            wait until rising_edge(aclk);
            s00_axi_rready <= '0';
        end procedure;
    begin
        -- 1. Reset he thong
        aresetn <= '0';
        wait for 50 ns;
        wait until rising_edge(aclk);
        aresetn <= '1';
        wait for 20 ns;

        -- 2. Nap A = 150 vao reg0 (0x0), B = 50 vao reg1 (0x4)
        axi_write(x"0", operand_a);
        axi_write(x"4", operand_b);

        -- 3. Che do CONG (reg2 = 0) -> Doc ket qua tai reg3 (0xC)
        axi_write(x"8", x"00000000");
        axi_read(x"C", res_add);
        wait for 20 ns;

        -- 4. Che do TRU (reg2 = 1) -> Doc ket qua tai reg3 (0xC)
        axi_write(x"8", x"00000001");
        axi_read(x"C", res_sub);
        wait for 20 ns;

        -- 5. Dao A = 50, B = 150 de test ket qua so am (-100)
        axi_write(x"0", operand_b);
        axi_write(x"4", operand_a);
        axi_read(x"C", res_sub_neg);
        wait for 20 ns;

        -- 6. Kiem tra tu dong
        assert (to_integer(signed(res_add)) = 200 and
                to_integer(signed(res_sub)) = 100 and
                to_integer(signed(res_sub_neg)) = -100)
            report "TEST FAILED: Ket qua cong/tru sai!" severity failure;

        report "Data match, test succeeded: 150+50=200, 150-50=100, 50-150=-100" severity note;
        wait;
    end process;
end Behavioral;
