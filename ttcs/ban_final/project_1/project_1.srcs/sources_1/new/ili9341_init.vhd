
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ili9341_init is
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;

        tx_busy   : in  std_logic;
        tx_done   : in  std_logic;

        tx_data   : out std_logic_vector(7 downto 0);
        tx_dc     : out std_logic;
        tx_start  : out std_logic;

        lcd_reset_n : out std_logic;
        init_done   : out std_logic
    );
end entity;

architecture RTL of ili9341_init is

    type state_type is (
        POWER_WAIT,
        RESET_LOW,
        RESET_HIGH,
        INIT_SEND,
        INIT_WAIT,
        INIT_DELAY,
        INIT_FINISH
    );

    signal state : state_type := POWER_WAIT;

    type init_array is array (0 to 58) of
        std_logic_vector(7 downto 0);

    constant INIT_DATA : init_array := (
        x"01", x"28",

        x"CF", x"00", x"C1", x"30",

        x"ED", x"64", x"03", x"12", x"81",

        x"CB", x"39", x"2C", x"00", x"34", x"02",

        x"F7", x"20",

        x"EA", x"00", x"00",

        x"C0", x"23",

        x"C1", x"10",

        x"C5", x"3E", x"28",

        x"C7", x"86",

        x"36", x"48",

        x"3A", x"55",

        x"B1", x"00", x"18",

        x"B6", x"08", x"82", x"27",

        x"F2", x"00",

        x"26", x"01",

        x"11",

        x"29",

        x"2A", x"00", x"00", x"00", x"EF",

        x"2B", x"00", x"00", x"01", x"3F",

        x"2C"
    );

    signal init_index : integer range 0 to 58 := 0;

    signal delay_counter : integer range 0 to 15000000 := 0;

    signal data_reg : std_logic_vector(7 downto 0) := (others => '0');
    signal dc_reg : std_logic := '0';
    signal start_reg : std_logic := '0';

    signal lcd_rst_reg : std_logic := '0';
    signal done_reg : std_logic := '0';

    function is_command(i : integer) return boolean is
    begin
        case i is
            when 0 | 1 | 2 | 6 | 11 | 17 | 19 |
                 22 | 24 | 26 | 29 | 31 | 33 | 35 |
                 38 | 42 | 44 | 46 | 47 | 48 | 53 | 58 =>
                return true;

            when others =>
                return false;
        end case;
    end function;

begin

    tx_data <= data_reg;
    tx_dc <= dc_reg;
    tx_start <= start_reg;

    lcd_reset_n <= lcd_rst_reg;
    init_done <= done_reg;

    process(clk)
    begin
        if rising_edge(clk) then

            if reset = '1' then

                state <= POWER_WAIT;

                init_index <= 0;
                delay_counter <= 0;

                data_reg <= (others => '0');
                dc_reg <= '0';
                start_reg <= '0';

                lcd_rst_reg <= '0';
                done_reg <= '0';

            else

                start_reg <= '0';

                case state is

                    when POWER_WAIT =>

                        lcd_rst_reg <= '0';

                        if delay_counter >= 15000000 then
                            delay_counter <= 0;
                            state <= RESET_LOW;
                        else
                            delay_counter <= delay_counter + 1;
                        end if;

                    when RESET_LOW =>

                        lcd_rst_reg <= '0';

                        if delay_counter >= 1000000 then
                            delay_counter <= 0;
                            lcd_rst_reg <= '1';
                            state <= RESET_HIGH;
                        else
                            delay_counter <= delay_counter + 1;
                        end if;

                    when RESET_HIGH =>

                        lcd_rst_reg <= '1';

                        if delay_counter >= 1000000 then
                            delay_counter <= 0;
                            init_index <= 0;
                            state <= INIT_SEND;
                        else
                            delay_counter <= delay_counter + 1;
                        end if;

                    when INIT_SEND =>

                        if tx_busy = '0' then

                            data_reg <= INIT_DATA(init_index);

                            if is_command(init_index) then
                                dc_reg <= '0';
                            else
                                dc_reg <= '1';
                            end if;

                            start_reg <= '1';
                            state <= INIT_WAIT;

                        end if;

                    when INIT_WAIT =>

                        if tx_done = '1' then

                            if init_index = 0 then
                                delay_counter <= 0;
                                state <= INIT_DELAY;

                            elsif init_index = 46 then
                                delay_counter <= 0;
                                state <= INIT_DELAY;

                            elsif init_index = 58 then
                                state <= INIT_FINISH;

                            else
                                init_index <= init_index + 1;
                                state <= INIT_SEND;
                            end if;

                        end if;

                    when INIT_DELAY =>

                        if init_index = 0 then

                            if delay_counter >= 500000 then
                                delay_counter <= 0;
                                init_index <= init_index + 1;
                                state <= INIT_SEND;
                            else
                                delay_counter <= delay_counter + 1;
                            end if;

                        else

                            -- 120 ms sau lenh Sleep Out 0x11
                            if delay_counter >= 12000000 then
                                delay_counter <= 0;
                                init_index <= init_index + 1;
                                state <= INIT_SEND;
                            else
                                delay_counter <= delay_counter + 1;
                            end if;

                        end if;

                    when INIT_FINISH =>

                        done_reg <= '1';
                        state <= INIT_FINISH;

                end case;

            end if;
        end if;
    end process;

end architecture;
