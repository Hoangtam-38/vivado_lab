
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ili9341_spi is
end entity;

architecture sim of tb_ili9341_spi is

    signal clk : std_logic := '0';
    signal reset_n : std_logic := '0';

    signal tx_data : std_logic_vector(7 downto 0) := x"00";
    signal tx_start : std_logic := '0';
    signal finish_req : std_logic := '0';

    signal tx_busy : std_logic;
    signal tx_done : std_logic;

    signal spi_clk : std_logic;
    signal spi_mosi : std_logic;
    signal spi_cs : std_logic;

    constant CLK_PERIOD : time := 20 ns;

begin

    clk <= not clk after CLK_PERIOD / 2;

    DUT : entity work.ili9341_spi
        generic map (
            SPI_DIV => 4
        )
        port map (
            clk => clk,
            reset_n => reset_n,

            tx_data => tx_data,
            tx_start => tx_start,
            finish_req => finish_req,

            tx_busy => tx_busy,
            tx_done => tx_done,

            spi_clk => spi_clk,
            spi_mosi => spi_mosi,
            spi_cs => spi_cs
        );

    stimulus : process
        variable received : std_logic_vector(7 downto 0);
    begin

        -- Reset
        reset_n <= '0';
        wait for 100 ns;
        reset_n <= '1';

        wait until rising_edge(clk);

        -- Gui byte A5
        tx_data <= x"A5";
        tx_start <= '1';

        wait until rising_edge(clk);
        tx_start <= '0';

        -- Kiem tra CS va BUSY
        wait for 1 ns;

        assert spi_cs = '0'
            report "LOI: CS khong duoc keo xuong"
            severity error;

        assert tx_busy = '1'
            report "LOI: BUSY khong duoc bat"
            severity error;

        -- Lay mau 8 bit MOSI tai canh len SCK
        for i in 7 downto 0 loop
            wait until rising_edge(spi_clk);
            wait for 1 ns;
            received(i) := spi_mosi;
        end loop;

        assert received = x"A5"
            report "LOI: Du lieu MOSI khong dung MSB-first"
            severity error;

        -- Cho truyen hoan tat
        wait until tx_done = '1';
        wait for 1 ns;

        assert tx_busy = '0'
            report "LOI: BUSY van bang 1 sau khi truyen"
            severity error;

        assert spi_cs = '0'
            report "LOI: CS bi nha truoc finish_req"
            severity error;

        -- Ket thuc khung
        finish_req <= '1';
        wait until rising_edge(clk);
        finish_req <= '0';

        wait for 1 ns;

        assert spi_cs = '1'
            report "LOI: CS khong duoc nha sau finish_req"
            severity error;

        assert spi_clk = '0'
            report "LOI: SCK khong tro ve muc 0"
            severity error;

        report "PASS: tb_ili9341_spi" severity note;

        wait;
    end process;

end architecture;
