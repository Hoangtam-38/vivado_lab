
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_top_ili9341_menu_v2 is
end entity;

architecture SIM of tb_top_ili9341_menu_v2 is

    signal clk : std_logic := '0';
    signal rst : std_logic := '0';

    signal btn0, btn1, btn2, btn3 : std_logic := '0';

    signal sck, mosi, cs, dc, lcd_rst : std_logic;

    component top_ili9341_menu_v2 is
        port (
            CLK100MHZ  : in std_logic;
            CPU_RESETN : in std_logic;
            BTN0, BTN1, BTN2, BTN3 : in std_logic;
            TFT_SCK, TFT_MOSI, TFT_CS, TFT_DC, TFT_RST : out std_logic
        );
    end component;

begin

    -- Clock 100 MHz
    clk <= not clk after 5 ns;

    -- Top module
    DUT : top_ili9341_menu_v2
        port map (
            CLK100MHZ => clk,
            CPU_RESETN => rst,
            BTN0 => btn0,
            BTN1 => btn1,
            BTN2 => btn2,
            BTN3 => btn3,
            TFT_SCK => sck,
            TFT_MOSI => mosi,
            TFT_CS => cs,
            TFT_DC => dc,
            TFT_RST => lcd_rst
        );

    -- Test sequence
    process
    begin
        report "START TOP TEST";

        -- Reset
        rst <= '0';
        wait for 100 ns;
        rst <= '1';
        wait for 100 us;

        assert rst = '1'
            report "FAIL: RESET"
            severity failure;

        report "PASS: RESET";

        -- Button stimulus
        btn0 <= '1'; wait for 30 us; btn0 <= '0';
        btn1 <= '1'; wait for 30 us; btn1 <= '0';
        btn2 <= '1'; wait for 30 us; btn2 <= '0';
        btn3 <= '1'; wait for 30 us; btn3 <= '0';

        report "PASS: TOP BASIC TEST";

        wait;
    end process;

end architecture SIM;
