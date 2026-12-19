
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_menu_controller is
end entity;

architecture SIM of tb_menu_controller is

    signal clk : std_logic := '0';
    signal reset : std_logic := '1';

    signal BTN0 : std_logic := '0';
    signal BTN1 : std_logic := '0';
    signal BTN2 : std_logic := '0';
    signal BTN3 : std_logic := '0';

    signal menu_sel : std_logic_vector(1 downto 0);
    signal page_sel : std_logic_vector(1 downto 0);

    constant CLK_PERIOD : time := 1 us;

begin

    clk <= not clk after CLK_PERIOD / 2;

    DUT : entity work.menu_controller
        generic map (
            CLK_FREQ_HZ => 1000,
            DEBOUNCE_MS => 2
        )
        port map (
            clk100 => clk,
            reset => reset,

            BTN0 => BTN0,
            BTN1 => BTN1,
            BTN2 => BTN2,
            BTN3 => BTN3,

            menu_sel => menu_sel,
            page_sel => page_sel
        );

    STIMULUS : process
    begin

        ------------------------------------------------
        -- RESET
        ------------------------------------------------

        reset <= '1';
        wait for 10 us;

        reset <= '0';
        wait for 5 us;

        assert menu_sel = "01"
            report "LOI: Menu ban dau sai"
            severity error;

        assert page_sel = "00"
            report "LOI: Page ban dau sai"
            severity error;

        ------------------------------------------------
        -- BTN0: 01 -> 11
        -- GIU NUT LIEN TUC DE KIEM TRA CHONG LAP
        ------------------------------------------------

        BTN0 <= '1';
        wait for 20 us;

        assert menu_sel = "11"
            report "LOI: BTN0 khong chuyen 01 -> 11"
            severity error;

        -- Tiep tuc giu nut, khong tha ra
        wait for 20 us;

        assert menu_sel = "11"
            report "LOI: BTN0 bi lap su kien khi giu nut"
            severity error;

        -- Bay gio moi tha nut
        BTN0 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- BTN1: 11 -> 01
        ------------------------------------------------

        BTN1 <= '1';
        wait for 20 us;

        assert menu_sel = "01"
            report "LOI: BTN1 khong chuyen 11 -> 01"
            severity error;

        BTN1 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- BTN1: 01 -> 10
        ------------------------------------------------

        BTN1 <= '1';
        wait for 20 us;

        assert menu_sel = "10"
            report "LOI: BTN1 khong chuyen 01 -> 10"
            severity error;

        BTN1 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- BTN2: VAO TRANG 10
        ------------------------------------------------

        BTN2 <= '1';
        wait for 20 us;

        assert page_sel = "10"
            report "LOI: BTN2 khong vao trang 10"
            severity error;

        BTN2 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- BTN0 KHI DANG O TRANG CON
        -- MENU KHONG DUOC THAY DOI
        ------------------------------------------------

        BTN0 <= '1';
        wait for 20 us;

        assert menu_sel = "10"
            report "LOI: Menu thay doi khi dang o trang con"
            severity error;

        BTN0 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- BTN3: QUAY VE MENU CHINH
        ------------------------------------------------

        BTN3 <= '1';
        wait for 20 us;

        assert page_sel = "00"
            report "LOI: BTN3 khong quay ve menu chinh"
            severity error;

        BTN3 <= '0';
        wait for 10 us;

        ------------------------------------------------
        -- FINISH
        ------------------------------------------------

        report "===================================="
            severity note;

        report "PASS: tb_menu_controller"
            severity note;

        report "===================================="
            severity note;

        wait;

    end process;

end architecture SIM;
