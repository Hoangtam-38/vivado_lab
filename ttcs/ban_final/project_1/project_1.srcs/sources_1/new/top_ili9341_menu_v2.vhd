library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

use work.menu_display_pkg.ALL;

entity top_ili9341_menu_v2 is
    port (
        CLK100MHZ  : in  std_logic;
        CPU_RESETN : in  std_logic;

        BTN0 : in std_logic;
        BTN1 : in std_logic;
        BTN2 : in std_logic;
        BTN3 : in std_logic;

        TFT_SCK  : out std_logic;
        TFT_MOSI : out std_logic;
        TFT_CS   : out std_logic;
        TFT_DC   : out std_logic;
        TFT_RST  : out std_logic
    );
end entity top_ili9341_menu_v2;


architecture RTL of top_ili9341_menu_v2 is

    constant LCD_WIDTH  : integer := 240;
    constant LCD_HEIGHT : integer := 320;

    ----------------------------------------------------------------
    -- CLOCK WIZARD
    -- 100 MHz -> 50 MHz
    ----------------------------------------------------------------

    component clk_wiz_0 is
        port (
            clk_out1 : out std_logic;
            reset    : in  std_logic;
            locked   : out std_logic;
            clk_in1  : in  std_logic
        );
    end component;

    signal clk50       : std_logic;
    signal clk_locked  : std_logic;
    signal clk_reset   : std_logic;
    signal reset_int   : std_logic;
    signal reset_n_int : std_logic;

    ----------------------------------------------------------------
    -- MAIN FSM
    ----------------------------------------------------------------

    type state_type is (
        WAIT_INIT,
        SEND_RAMWR,
        WAIT_RAMWR,

        PIXEL_BASE_CALC,
        PIXEL_TEXT_CALC,

        PIXEL_HIGH_SEND,
        PIXEL_HIGH_WAIT,

        PIXEL_LOW_SEND,
        PIXEL_LOW_WAIT,

        FRAME_FINISH,
        FRAME_DONE
    );

    signal state : state_type := WAIT_INIT;

    ----------------------------------------------------------------
    -- FORCE ONE-HOT FSM
    -- Giúp gi?m logic gi?i mã state và h? tr? timing
    ----------------------------------------------------------------

    attribute fsm_encoding : string;
    attribute fsm_encoding of state : signal is "one_hot";

    ----------------------------------------------------------------
    -- MENU
    ----------------------------------------------------------------

    signal menu_sel : std_logic_vector(1 downto 0);
    signal page_sel : std_logic_vector(1 downto 0);

    signal frame_menu : std_logic_vector(1 downto 0) := "01";
    signal frame_page : std_logic_vector(1 downto 0) := "00";

    ----------------------------------------------------------------
    -- LCD INITIALIZATION
    ----------------------------------------------------------------

    signal init_tx_data  : std_logic_vector(7 downto 0);
    signal init_tx_dc    : std_logic;
    signal init_tx_start : std_logic;
    signal init_done     : std_logic;
    signal lcd_reset_n   : std_logic;

    ----------------------------------------------------------------
    -- SPI
    ----------------------------------------------------------------

    signal spi_tx_data  : std_logic_vector(7 downto 0);
    signal spi_tx_start : std_logic;

    signal disp_tx_start : std_logic := '0';

    signal spi_tx_busy : std_logic;
    signal spi_tx_done : std_logic;

    signal spi_finish : std_logic := '0';

    signal spi_clk_sig  : std_logic;
    signal spi_mosi_sig : std_logic;
    signal spi_cs_sig   : std_logic;
    signal spi_dc_sig   : std_logic;

    ----------------------------------------------------------------
    -- DISPLAY DATA
    ----------------------------------------------------------------

    signal disp_tx_data_reg :
        std_logic_vector(7 downto 0) := x"00";

    signal disp_dc_reg : std_logic := '1';

    ----------------------------------------------------------------
    -- PIXEL POSITION
    ----------------------------------------------------------------

    signal pixel_x :
        integer range 0 to LCD_WIDTH-1 := 0;

    signal pixel_y :
        integer range 0 to LCD_HEIGHT-1 := 0;

    signal pixel_color :
        std_logic_vector(15 downto 0) := x"0841";

    ----------------------------------------------------------------
    -- DRAWING PIPELINE
    ----------------------------------------------------------------

    signal base_stage :
        integer range 0 to 4 := 0;

    signal text_stage :
        integer range 0 to 6 := 0;

begin

    ----------------------------------------------------------------
    -- CLOCK WIZARD
    ----------------------------------------------------------------

    clk_reset <= not CPU_RESETN;

    U_CLK : clk_wiz_0
        port map (
            clk_out1 => clk50,
            reset    => clk_reset,
            locked   => clk_locked,
            clk_in1  => CLK100MHZ
        );

    ----------------------------------------------------------------
    -- RESET
    ----------------------------------------------------------------

    reset_int   <= (not CPU_RESETN) or (not clk_locked);
    reset_n_int <= not reset_int;

    ----------------------------------------------------------------
    -- TFT OUTPUT
    ----------------------------------------------------------------

    TFT_SCK  <= spi_clk_sig;
    TFT_MOSI <= spi_mosi_sig;
    TFT_CS   <= spi_cs_sig;
    TFT_DC   <= spi_dc_sig;
    TFT_RST  <= lcd_reset_n;

    ----------------------------------------------------------------
    -- MENU CONTROLLER
    -- GI? NGUYÊN 50 MHz
    ----------------------------------------------------------------

    U_MENU : entity work.menu_controller
        generic map (
            CLK_FREQ_HZ => 50000000,
            DEBOUNCE_MS => 20
        )
        port map (
            clk100   => clk50,
            reset    => reset_int,

            BTN0 => BTN0,
            BTN1 => BTN1,
            BTN2 => BTN2,
            BTN3 => BTN3,

            menu_sel => menu_sel,
            page_sel => page_sel
        );

    ----------------------------------------------------------------
    -- ILI9341 INITIALIZATION
    -- 50 MHz
    ----------------------------------------------------------------

    U_INIT : entity work.ili9341_init
        port map (
            clk => clk50,
            reset => reset_int,

            tx_busy => spi_tx_busy,
            tx_done => spi_tx_done,

            tx_data => init_tx_data,
            tx_dc => init_tx_dc,
            tx_start => init_tx_start,

            lcd_reset_n => lcd_reset_n,
            init_done => init_done
        );

    ----------------------------------------------------------------
    -- ILI9341 SPI
    -- GI? NGUYÊN SPI_DIV = 4
    ----------------------------------------------------------------

    U_SPI : entity work.ili9341_spi
        generic map (
            SPI_DIV => 4
        )
        port map (
            clk => clk50,
            reset_n => reset_n_int,

            tx_data => spi_tx_data,
            tx_start => spi_tx_start,
            finish_req => spi_finish,

            tx_busy => spi_tx_busy,
            tx_done => spi_tx_done,

            spi_clk => spi_clk_sig,
            spi_mosi => spi_mosi_sig,
            spi_cs => spi_cs_sig
        );

    ----------------------------------------------------------------
    -- SPI START SELECT
    ----------------------------------------------------------------

    spi_tx_start <=
        init_tx_start when init_done = '0'
        else disp_tx_start;

    ----------------------------------------------------------------
    -- SPI DATA / DC SELECT
    ----------------------------------------------------------------

    process(
        init_done,
        init_tx_data,
        init_tx_dc,
        disp_tx_data_reg,
        disp_dc_reg
    )
    begin

        if init_done = '0' then

            spi_tx_data <= init_tx_data;
            spi_dc_sig  <= init_tx_dc;

        else

            spi_tx_data <= disp_tx_data_reg;
            spi_dc_sig  <= disp_dc_reg;

        end if;

    end process;

    ----------------------------------------------------------------
    -- MAIN DISPLAY FSM
    -- 50 MHz
    ----------------------------------------------------------------

    process(clk50)
    begin

        if rising_edge(clk50) then

            if reset_int = '1' then

                state <= WAIT_INIT;

                pixel_x <= 0;
                pixel_y <= 0;

                pixel_color <= x"0841";

                base_stage <= 0;
                text_stage <= 0;

                frame_menu <= "01";
                frame_page <= "00";

                disp_tx_start <= '0';
                spi_finish <= '0';

                disp_tx_data_reg <= x"00";
                disp_dc_reg <= '1';

            else

                ----------------------------------------------------
                -- DEFAULT PULSE
                ----------------------------------------------------

                disp_tx_start <= '0';
                spi_finish <= '0';

                ----------------------------------------------------
                -- FSM
                ----------------------------------------------------

                case state is

--                    =================================================
                    -- WAIT LCD INITIALIZATION
             --       =================================================

                    when WAIT_INIT =>

                        if init_done = '1' then

                            frame_menu <= menu_sel;
                            frame_page <= page_sel;

                            pixel_x <= 0;
                            pixel_y <= 0;

                            pixel_color <= x"0841";

                            base_stage <= 0;
                            text_stage <= 0;

                            spi_finish <= '1';

                            state <= SEND_RAMWR;

                        end if;


--                    =================================================
                    -- SEND RAM WRITE COMMAND
                   -- =================================================

                    when SEND_RAMWR =>

                        if spi_tx_busy = '0' then

                            disp_tx_data_reg <= x"2C";
                            disp_dc_reg <= '0';

                            disp_tx_start <= '1';

                            state <= WAIT_RAMWR;

                        end if;


--                    =================================================
                    -- WAIT RAM WRITE
                 --   =================================================

                    when WAIT_RAMWR =>

                        if spi_tx_done = '1' then

                            pixel_x <= 0;
                            pixel_y <= 0;

                            pixel_color <= x"0841";

                            base_stage <= 0;
                            text_stage <= 0;

                            state <= PIXEL_BASE_CALC;

                        end if;


--                    =================================================
                    -- BASE GRAPHIC CALCULATION
         --           =================================================

                    when PIXEL_BASE_CALC =>

                        pixel_color <= draw_pixel_base_stage(
                            pixel_x,
                            pixel_y,
                            frame_menu,
                            frame_page,
                            pixel_color,
                            base_stage
                        );

                        if base_stage = 4 then

                            text_stage <= 0;

                            state <= PIXEL_TEXT_CALC;

                        else

                            base_stage <= base_stage + 1;

                        end if;


--                    =================================================
                    -- TEXT CALCULATION
         --           =================================================

                    when PIXEL_TEXT_CALC =>

                        pixel_color <= draw_pixel_text_stage(
                            pixel_x,
                            pixel_y,
                            frame_menu,
                            frame_page,
                            pixel_color,
                            text_stage
                        );

                        if text_stage = 6 then

                            state <= PIXEL_HIGH_SEND;

                        else

                            text_stage <= text_stage + 1;

                        end if;


--                    =================================================
                    -- SEND HIGH BYTE
  --                 =================================================

                    when PIXEL_HIGH_SEND =>

                        if spi_tx_busy = '0' then

                            disp_tx_data_reg <=
                                pixel_color(15 downto 8);

                            disp_dc_reg <= '1';

                            disp_tx_start <= '1';

                            state <= PIXEL_HIGH_WAIT;

                        end if;


--                    =================================================
                    -- WAIT HIGH BYTE
--           --         =================================================

                    when PIXEL_HIGH_WAIT =>

                        if spi_tx_done = '1' then

                            state <= PIXEL_LOW_SEND;

                        end if;


---                    =================================================
                    -- SEND LOW BYTE
            --        =================================================

                    when PIXEL_LOW_SEND =>

                        if spi_tx_busy = '0' then

                            disp_tx_data_reg <=
                                pixel_color(7 downto 0);

                            disp_dc_reg <= '1';

                            disp_tx_start <= '1';

                            state <= PIXEL_LOW_WAIT;

                        end if;


--                    =================================================
                    -- WAIT LOW BYTE
               --     =================================================

                    when PIXEL_LOW_WAIT =>

                        if spi_tx_done = '1' then

                            ------------------------------------------------
                            -- END OF FRAME
                            ------------------------------------------------

                            if (pixel_x = LCD_WIDTH-1) and
                               (pixel_y = LCD_HEIGHT-1) then

                                state <= FRAME_FINISH;

                            else

                                ------------------------------------------------
                                -- NEXT PIXEL
                                ------------------------------------------------

                                if pixel_x = LCD_WIDTH-1 then

                                    pixel_x <= 0;
                                    pixel_y <= pixel_y + 1;

                                else

                                    pixel_x <= pixel_x + 1;

                                end if;

                                pixel_color <= x"0841";

                                base_stage <= 0;
                                text_stage <= 0;

                                state <= PIXEL_BASE_CALC;

                            end if;

                        end if;


--                    =================================================
                    -- FINISH FRAME
          --          =================================================

                    when FRAME_FINISH =>

                        spi_finish <= '1';

                        state <= FRAME_DONE;


--                    =================================================
                    -- WAIT MENU CHANGE
--              --      =================================================

                    when FRAME_DONE =>

                        if (menu_sel /= frame_menu) or
                           (page_sel /= frame_page) then

                            frame_menu <= menu_sel;
                            frame_page <= page_sel;

                            pixel_x <= 0;
                            pixel_y <= 0;

                            pixel_color <= x"0841";

                            base_stage <= 0;
                            text_stage <= 0;

                            state <= SEND_RAMWR;

                        end if;


                    --=================================================
                    -- DEFAULT
                   -- =================================================

                    when others =>

                        state <= WAIT_INIT;

                end case;

            end if;

        end if;

    end process;

end architecture RTL;