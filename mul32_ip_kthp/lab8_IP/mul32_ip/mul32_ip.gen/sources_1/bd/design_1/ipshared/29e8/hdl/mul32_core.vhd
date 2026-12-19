----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/19/2026 02:49:50 PM
-- Design Name: 
-- Module Name: mul32_core - Behavioral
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

entity mul32_core is
    port (
        clk     : in  std_logic;
        rst_n   : in  std_logic;
        start   : in  std_logic;
        a_in    : in  std_logic_vector(31 downto 0);
        b_in    : in  std_logic_vector(31 downto 0);
        prod_lo : out std_logic_vector(31 downto 0);
        prod_hi : out std_logic_vector(31 downto 0);
        done    : out std_logic;
        busy    : out std_logic
    );
end mul32_core;

architecture Behavioral of mul32_core is
    type state_t is (S_IDLE, S_RUN, S_DONE);
    signal state    : state_t := S_IDLE;
    signal start_d  : std_logic := '0';
    signal count    : unsigned(5 downto 0) := (others => '0');
    signal mcand    : unsigned(63 downto 0) := (others => '0');
    signal mplier   : unsigned(31 downto 0) := (others => '0');
    signal acc      : unsigned(63 downto 0) := (others => '0');
    signal done_reg : std_logic := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                state    <= S_IDLE;
                start_d  <= '0';
                count    <= (others => '0');
                mcand    <= (others => '0');
                mplier   <= (others => '0');
                acc      <= (others => '0');
                done_reg <= '0';
            else
                start_d <= start;

                case state is
                    when S_IDLE =>
                        if (start = '1' and start_d = '0') then
                            mcand    <= resize(unsigned(a_in), 64);
                            mplier   <= unsigned(b_in);
                            acc      <= (others => '0');
                            count    <= (others => '0');
                            done_reg <= '0';
                            state    <= S_RUN;
                        end if;

                    when S_RUN =>
                        if mplier(0) = '1' then
                            acc <= acc + mcand;
                        end if;
                        mcand  <= shift_left(mcand, 1);
                        mplier <= shift_right(mplier, 1);

                        if count = to_unsigned(31, 6) then
                            state <= S_DONE;
                        else
                            count <= count + 1;
                        end if;

                    when S_DONE =>
                        done_reg <= '1';
                        if start = '0' then
                            state <= S_IDLE;
                        end if;
                end case;
            end if;
        end if;
    end process;

    prod_lo <= std_logic_vector(acc(31 downto 0));
    prod_hi <= std_logic_vector(acc(63 downto 32));
    done    <= done_reg;
    busy    <= '1' when state = S_RUN else '0';
end Behavioral;
