----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/16/2026 08:20:22 AM
-- Design Name: 
-- Module Name: tb_pwm_core - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_pwm_core is
--  Port ( );
end tb_pwm_core;

architecture Behavioral of tb_pwm_core is
    constant N          : integer := 32;
    constant CLK_PERIOD : time    := 10 ns; -- 100 MHz

    signal clk     : std_logic := '0';
    signal rst     : std_logic := '0';
    signal period  : std_logic_vector(N-1 downto 0) := (others => '0');
    signal duty    : std_logic_vector(N-1 downto 0) := (others => '0');
    signal pwm_out : std_logic;
begin

    DUT: entity work.pwm_core
        generic map (
            N => N
        )
        port map (
            clk     => clk,
            rst     => rst,
            period  => period,
            duty    => duty,
            pwm_out => pwm_out
        );

    -- Tao xung nhip 100 MHz
    clk <= not clk after CLK_PERIOD / 2;

    stim_proc: process
    begin
        -- 1. Reset tich cuc muc thap
        rst    <= '0';
        period <= x"10000000"; -- ~16 xung clock / chu ky PWM (100 MHz => ~6.25 MHz)
        duty   <= x"40000000"; -- ~25% duty
        wait for 40 ns;
    
        -- 2. Nha reset, kiem tra duty ~ 25%
        wait until falling_edge(clk);
        rst <= '1';
        wait for 200 ns;
    
        -- 3. Doi duty ~ 50%
        wait until falling_edge(clk);
        duty <= x"80000000";
        wait for 200 ns;
    
        -- 4. Doi duty ~ 75%
        wait until falling_edge(clk);
        duty <= x"C0000000";
        wait for 200 ns;
    
        -- 5. Kiem tra lai reset
        wait until falling_edge(clk);
        rst <= '0';
        wait for 50 ns;
    
        assert false report "KET THUC MO PHONG PWM_CORE" severity note;
        wait;
    end process;
end Behavioral;
