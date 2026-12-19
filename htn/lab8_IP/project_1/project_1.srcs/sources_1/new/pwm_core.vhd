----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/16/2026 08:18:50 AM
-- Design Name: 
-- Module Name: pwm_core - Behavioral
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

entity pwm_core is
generic (
        N : integer := 32
    );
    port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        period  : in  std_logic_vector(N-1 downto 0);
        duty    : in  std_logic_vector(N-1 downto 0);
        pwm_out : out std_logic
    );
end pwm_core;

architecture Behavioral of pwm_core is
    signal period_r   : unsigned(N-1 downto 0);
    signal duty_r     : unsigned(N-1 downto 0);
    signal period_cnt : unsigned(N-1 downto 0);
    signal pwm_r      : std_logic;
begin

    -- 1. Chot gia tri chu ky (period) va do rong xung (duty)
    creg: process (clk, rst)
    begin
        if (rst = '0') then
            period_r <= (others => '0');
            duty_r   <= (others => '0');
        elsif (clk'event and clk = '0') then
            period_r <= unsigned(period);
            duty_r   <= unsigned(duty);
        end if;
    end process;

    -- 2. Bo dem tich luy chu ky
    cnt: process (clk, rst)
    begin
        if (rst = '0') then
            period_cnt <= (others => '0');
        elsif (clk'event and clk = '0') then
            period_cnt <= period_cnt + period_r;
        end if;
    end process;

    -- 3. Bo so sanh tao xung PWM ngo ra
    pwm: process (clk, rst)
    begin
        if (rst = '0') then
            pwm_r <= '0';
        elsif (clk'event and clk = '0') then
            if (period_cnt <= duty_r) then
                pwm_r <= '1';
            else
                pwm_r <= '0';
            end if;
        end if;
    end process;

    pwm_out <= pwm_r;
end Behavioral;
