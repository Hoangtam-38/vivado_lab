
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ili9341_spi is
    generic (
        SPI_DIV : integer := 4
    );
    port (
        clk       : in  std_logic;
        reset_n   : in  std_logic;

        tx_data   : in  std_logic_vector(7 downto 0);
        tx_start  : in  std_logic;
        finish_req : in std_logic;

        tx_busy   : out std_logic;
        tx_done   : out std_logic;

        spi_clk   : out std_logic;
        spi_mosi  : out std_logic;
        spi_cs    : out std_logic
    );
end entity;

architecture RTL of ili9341_spi is

    type state_type is (IDLE, TRANSFER);

    signal state : state_type := IDLE;

    signal clk_div_counter : integer range 0 to SPI_DIV-1 := 0;
    signal bit_count : integer range 0 to 7 := 0;

    signal shift_reg : std_logic_vector(7 downto 0) := (others => '0');

    signal sclk_reg : std_logic := '0';
    signal mosi_reg : std_logic := '0';
    signal cs_reg   : std_logic := '1';

    signal busy_reg : std_logic := '0';
    signal done_reg : std_logic := '0';

begin

    spi_clk <= sclk_reg;
    spi_mosi <= mosi_reg;
    spi_cs <= cs_reg;

    tx_busy <= busy_reg;
    tx_done <= done_reg;

    process(clk)
    begin
        if rising_edge(clk) then

            if reset_n = '0' then

                state <= IDLE;

                clk_div_counter <= 0;
                bit_count <= 0;

                shift_reg <= (others => '0');

                sclk_reg <= '0';
                mosi_reg <= '0';
                cs_reg <= '1';

                busy_reg <= '0';
                done_reg <= '0';

            else

                done_reg <= '0';

                if finish_req = '1' then

                    cs_reg <= '1';
                    sclk_reg <= '0';
                    busy_reg <= '0';
                    state <= IDLE;
                    clk_div_counter <= 0;

                else

                    case state is

                        when IDLE =>

                            sclk_reg <= '0';
                            busy_reg <= '0';

                            if tx_start = '1' then

                                shift_reg <= tx_data;
                                bit_count <= 0;
                                clk_div_counter <= 0;

                                mosi_reg <= tx_data(7);
                                cs_reg <= '0';

                                busy_reg <= '1';
                                state <= TRANSFER;

                            end if;

                        when TRANSFER =>

                            busy_reg <= '1';

                            if clk_div_counter = SPI_DIV-1 then

                                clk_div_counter <= 0;

                                if sclk_reg = '0' then

                                    -- Canh len: lay mau du lieu
                                    sclk_reg <= '1';

                                else

                                    -- Canh xuong: chuyen bit tiep theo
                                    sclk_reg <= '0';

                                    if bit_count = 7 then

                                        state <= IDLE;
                                        busy_reg <= '0';
                                        done_reg <= '1';

                                    else

                                        bit_count <= bit_count + 1;

                                        shift_reg <= shift_reg(6 downto 0) & '0';
                                        mosi_reg <= shift_reg(6);

                                    end if;

                                end if;

                            else
                                clk_div_counter <= clk_div_counter + 1;
                            end if;

                    end case;

                end if;

            end if;
        end if;
    end process;

end architecture;
