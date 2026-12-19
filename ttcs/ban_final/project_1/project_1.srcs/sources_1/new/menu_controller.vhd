
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity menu_controller is
    generic (
        CLK_FREQ_HZ : integer := 100000000;
        DEBOUNCE_MS : integer := 20
    );
    port (
        clk100   : in  std_logic;
        reset    : in  std_logic;

        BTN0 : in std_logic;
        BTN1 : in std_logic;
        BTN2 : in std_logic;
        BTN3 : in std_logic;

        menu_sel : out std_logic_vector(1 downto 0);
        page_sel : out std_logic_vector(1 downto 0)
    );
end entity;

architecture RTL of menu_controller is

    constant DEBOUNCE_COUNT :
        integer := (CLK_FREQ_HZ / 1000) * DEBOUNCE_MS;

    type counter_array is array (0 to 3) of
        integer range 0 to DEBOUNCE_COUNT;

    signal sync1 : std_logic_vector(3 downto 0) := (others => '0');
    signal sync2 : std_logic_vector(3 downto 0) := (others => '0');

    signal stable_btn : std_logic_vector(3 downto 0) := (others => '0');
    signal old_btn    : std_logic_vector(3 downto 0) := (others => '0');

    signal debounce_counter : counter_array := (others => 0);

    signal cursor : std_logic_vector(1 downto 0) := "01";
    signal page   : std_logic_vector(1 downto 0) := "00";

begin

    menu_sel <= cursor;
    page_sel <= page;

    process(clk100)
    begin
        if rising_edge(clk100) then

            if reset = '1' then

                sync1 <= (others => '0');
                sync2 <= (others => '0');
                stable_btn <= (others => '0');
                old_btn <= (others => '0');

                debounce_counter <= (others => 0);

                cursor <= "01";
                page <= "00";

            else

                sync1 <= BTN3 & BTN2 & BTN1 & BTN0;
                sync2 <= sync1;

                for i in 0 to 3 loop

                    if sync2(i) = stable_btn(i) then
                        debounce_counter(i) <= 0;

                    elsif debounce_counter(i) < DEBOUNCE_COUNT then
                        debounce_counter(i) <= debounce_counter(i) + 1;

                    else
                        stable_btn(i) <= sync2(i);
                        debounce_counter(i) <= 0;
                    end if;

                end loop;

                -- Su kien nhan nut: canh len
                if stable_btn(0) = '1' and old_btn(0) = '0' then

                    if page = "00" then
                        if cursor = "01" then
                            cursor <= "11";
                        elsif cursor = "10" then
                            cursor <= "01";
                        else
                            cursor <= "10";
                        end if;
                    end if;

                end if;

                if stable_btn(1) = '1' and old_btn(1) = '0' then

                    if page = "00" then
                        if cursor = "11" then
                            cursor <= "01";
                        elsif cursor = "01" then
                            cursor <= "10";
                        else
                            cursor <= "11";
                        end if;
                    end if;

                end if;

                if stable_btn(2) = '1' and old_btn(2) = '0' then

                    if page = "00" then
                        page <= cursor;
                    end if;

                end if;

                if stable_btn(3) = '1' and old_btn(3) = '0' then
                    page <= "00";
                end if;

                old_btn <= stable_btn;

            end if;
        end if;
    end process;

end architecture;
