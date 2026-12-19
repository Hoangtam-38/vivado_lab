library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_led_ip is
end tb_led_ip;

architecture behavior of tb_led_ip is

    -- Tham so cau hinh IP
    constant C_LED_WIDTH         : integer := 4;
    constant C_S00_AXI_DATA_WIDTH: integer := 32;
    constant C_S00_AXI_ADDR_WIDTH: integer := 4;
    constant CLK_PERIOD          : time    := 10 ns; -- 100 MHz

    -- Cac tin hieu hien thi tren Waveform (giong het anh mau)
    signal aclk     : std_logic := '0';
    signal aresetn  : std_logic := '0';
    signal addr1    : std_logic_vector(63 downto 0) := x"00000000C0000000";
    signal addr2    : std_logic_vector(63 downto 0) := x"00000000C0000004";
    signal prot     : std_logic_vector(2 downto 0)  := "000";
    signal data_wr1 : std_logic_vector(31 downto 0) := x"01234567";
    signal data_wr2 : std_logic_vector(31 downto 0) := x"89abcdef";
    signal data_rd1 : std_logic_vector(31 downto 0) := x"00000000";
    signal data_rd2 : std_logic_vector(31 downto 0) := x"00000000";
    signal resp     : std_logic_vector(1 downto 0)  := "00";

    -- Tin hieu noi bo giao tiep AXI4-Lite voi DUT
    signal LED_OUT         : std_logic_vector(C_LED_WIDTH-1 downto 0);
    signal s00_axi_awaddr  : std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal s00_axi_awvalid : std_logic := '0';
    signal s00_axi_awready : std_logic;
    signal s00_axi_wdata   : std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
    signal s00_axi_wstrb   : std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0) := (others => '0');
    signal s00_axi_wvalid  : std_logic := '0';
    signal s00_axi_wready  : std_logic;
    signal s00_axi_bresp   : std_logic_vector(1 downto 0);
    signal s00_axi_bvalid  : std_logic;
    signal s00_axi_bready  : std_logic := '0';
    signal s00_axi_araddr  : std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal s00_axi_arvalid : std_logic := '0';
    signal s00_axi_arready : std_logic;
    signal s00_axi_rdata   : std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
    signal s00_axi_rresp   : std_logic_vector(1 downto 0);
    signal s00_axi_rvalid  : std_logic;
    signal s00_axi_rready  : std_logic := '0';

begin

    -- Khoi tao DUT (led_ip_v1_0)
    DUT: entity work.led_ip_v1_0
        generic map (
            LED_WIDTH            => C_LED_WIDTH,
            C_S00_AXI_DATA_WIDTH => C_S00_AXI_DATA_WIDTH,
            C_S00_AXI_ADDR_WIDTH => C_S00_AXI_ADDR_WIDTH
        )
        port map (
            LED_OUT         => LED_OUT,
            s00_axi_aclk    => aclk,
            s00_axi_aresetn => aresetn,
            s00_axi_awaddr  => s00_axi_awaddr,
            s00_axi_awprot  => prot,
            s00_axi_awvalid => s00_axi_awvalid,
            s00_axi_awready => s00_axi_awready,
            s00_axi_wdata   => s00_axi_wdata,
            s00_axi_wstrb   => s00_axi_wstrb,
            s00_axi_wvalid  => s00_axi_wvalid,
            s00_axi_wready  => s00_axi_wready,
            s00_axi_bresp   => s00_axi_bresp,
            s00_axi_bvalid  => s00_axi_bvalid,
            s00_axi_bready  => s00_axi_bready,
            s00_axi_araddr  => s00_axi_araddr,
            s00_axi_arprot  => prot,
            s00_axi_arvalid => s00_axi_arvalid,
            s00_axi_arready => s00_axi_arready,
            s00_axi_rdata   => s00_axi_rdata,
            s00_axi_rresp   => s00_axi_rresp,
            s00_axi_rvalid  => s00_axi_rvalid,
            s00_axi_rready  => s00_axi_rready
        );

    -- Tao xung clock 100 MHz
    aclk <= not aclk after CLK_PERIOD / 2;

    -- Kich ban mo phong
    stim_proc: process
        procedure axi_write (
            constant addr_in : in std_logic_vector(63 downto 0);
            constant data_in : in std_logic_vector(31 downto 0)
        ) is
        begin
            wait until rising_edge(aclk);
            s00_axi_awaddr  <= addr_in(3 downto 0);
            s00_axi_awvalid <= '1';
            s00_axi_wdata   <= data_in;
            s00_axi_wstrb   <= "1111";
            s00_axi_wvalid  <= '1';
            s00_axi_bready  <= '1';

            loop
                wait until rising_edge(aclk);
                if s00_axi_awready = '1' then
                    s00_axi_awvalid <= '0';
                end if;
                if s00_axi_wready = '1' then
                    s00_axi_wvalid <= '0';
                end if;
                exit when (s00_axi_awvalid = '0' and s00_axi_wvalid = '0');
            end loop;

            if s00_axi_bvalid /= '1' then
                wait until rising_edge(aclk) and s00_axi_bvalid = '1';
            end if;
            resp <= s00_axi_bresp;
            wait until rising_edge(aclk);
            s00_axi_bready <= '0';
        end procedure;

        procedure axi_read (
            constant addr_in  : in  std_logic_vector(63 downto 0);
            signal   data_out : out std_logic_vector(31 downto 0)
        ) is
        begin
            wait until rising_edge(aclk);
            s00_axi_araddr  <= addr_in(3 downto 0);
            s00_axi_arvalid <= '1';
            s00_axi_rready  <= '1';

            wait until rising_edge(aclk) and s00_axi_arready = '1';
            s00_axi_arvalid <= '0';

            if s00_axi_rvalid /= '1' then
                wait until rising_edge(aclk) and s00_axi_rvalid = '1';
            end if;
            data_out <= s00_axi_rdata;
            resp     <= s00_axi_rresp;
            wait until rising_edge(aclk);
            s00_axi_rready <= '0';
        end procedure;

    begin
        -- 1. Reset muc thap trong 50 ns
        aresetn <= '0';
        wait for 50 ns;
        wait until rising_edge(aclk);
        aresetn <= '1';
        wait for 20 ns;

        -- 2. Ghi du lieu vao addr1 (0xC0000000) va addr2 (0xC0000004)
        axi_write(addr1, data_wr1);
        wait for 20 ns;
        axi_write(addr2, data_wr2);
        wait for 70 ns;

        -- 3. Doc lai du lieu tu addr1 va addr2
        axi_read(addr1, data_rd1);
        wait for 20 ns;
        axi_read(addr2, data_rd2);
        wait for 20 ns;

        -- 4. Kiem tra ket qua
        if (data_wr1 = data_rd1) and (data_wr2 = data_rd2) then
            report "Data match, test succeeded" severity note;
        else
            report "Data do not match, test failed" severity error;
        end if;

        wait;
    end process;

end behavior;