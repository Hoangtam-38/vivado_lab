
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ili9341_init is
end entity;

architecture sim of tb_ili9341_init is

    signal clk : std_logic := '0';
    signal reset : std_logic := '1';

    signal tx_busy : std_logic := '0';
    signal tx_done : std_logic := '0';

    signal tx_data : std_logic_vector(7 downto 0);
    signal tx_dc : std_logic;
    signal tx_start : std_logic;

    signal lcd_reset_n : std_logic;
    signal init_done : std_logic;

    constant CLK_PERIOD : time := 20 ns;

    signal byte_count : integer := 0;

    function expected_dc(i : integer) return std_logic is
    begin
        case i is
            when 0 | 1 | 2 | 6 | 11 | 17 | 19 |
                 22 | 24 | 26 | 29 | 31 | 33 | 35 |
                 38 | 42 | 44 | 46 | 47 | 48 | 53 | 58 =>
                return '0';

            when others =>
                return '1';
        end case;
    end function;

begin

    clk <= not clk after CLK_PERIOD / 2;

    DUT : entity work.ili9341_init
        port map (
            clk => clk,
            reset => reset,

            tx_busy => tx_busy,
            tx_done => tx_done,

            tx_data => tx_data,
            tx_dc => tx_dc,
            tx_start => tx_start,

            lcd_reset_n => lcd_reset_n,
            init_done => init_done
        );

    -- Gia lap SPI transmitter
    spi_model : process
    begin

        wait until rising_edge(clk);

        if tx_start = '1' then

            tx_busy <= '1';

            wait for 60 ns;

            tx_busy <= '0';
            tx_done <= '1';

            wait until rising_edge(clk);

            tx_done <= '0';

        end if;

    end process;

    -- Kiem tra tung byte gui di
    monitor : process(clk)
        variable index_value : integer := 0;
    begin

        if rising_edge(clk) then

            if reset = '1' then
                index_value := 0;
                byte_count <= 0;

            elsif tx_start = '1' then

                assert index_value <= 58
                    report "LOI: Gui qua 59 byte khoi tao"
                    severity error;

                assert tx_dc = expected_dc(index_value)
                    report "LOI: DC sai tai byte thu " &
                           integer'image(index_value)
                    severity error;

                index_value := index_value + 1;
                byte_count <= index_value;

            end if;

        end if;

    end process;

    stimulus : process
    begin

        reset <= '1';
        wait for 100 ns;
        reset <= '0';

        -- Cho module khoi tao hoan tat
        wait until init_done = '1';

        wait for 100 ns;

        assert lcd_reset_n = '1'
            report "LOI: LCD reset chua duoc nha"
            severity error;

        assert byte_count = 59
            report "LOI: So byte khoi tao khong bang 59"
            severity error;

        report "PASS: tb_ili9341_init" severity note;

        wait;

    end process;

end architecture;
