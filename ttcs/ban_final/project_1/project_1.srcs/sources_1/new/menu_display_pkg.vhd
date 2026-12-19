library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

use work.font_5x7_pkg.ALL;

package menu_display_pkg is

    function text_pixel(
        txt   : string;
        x     : integer;
        y     : integer;
        px    : integer;
        py    : integer;
        scale : integer
    ) return boolean;

    function draw_pixel_base_stage(
        px            : integer;
        py            : integer;
        menu_value    : std_logic_vector(1 downto 0);
        page_value    : std_logic_vector(1 downto 0);
        current_color : std_logic_vector(15 downto 0);
        base_stage    : integer
    ) return std_logic_vector;

    function draw_pixel_text_stage(
        px            : integer;
        py            : integer;
        menu_value    : std_logic_vector(1 downto 0);
        page_value    : std_logic_vector(1 downto 0);
        current_color : std_logic_vector(15 downto 0);
        text_stage    : integer
    ) return std_logic_vector;

    function draw_pixel_base(
        px         : integer;
        py         : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0)
    ) return std_logic_vector;

    function draw_pixel_text(
        px         : integer;
        py         : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0);
        base_color : std_logic_vector(15 downto 0)
    ) return std_logic_vector;

    function draw_pixel(
        index      : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0)
    ) return std_logic_vector;

end package menu_display_pkg;


package body menu_display_pkg is

    constant C_BLACK  : std_logic_vector(15 downto 0) := x"0000";
    constant C_WHITE  : std_logic_vector(15 downto 0) := x"FFFF";
    constant C_RED    : std_logic_vector(15 downto 0) := x"F800";
    constant C_GREEN  : std_logic_vector(15 downto 0) := x"07E0";
    constant C_BLUE   : std_logic_vector(15 downto 0) := x"001F";
    constant C_YELLOW : std_logic_vector(15 downto 0) := x"FFE0";
    constant C_BG     : std_logic_vector(15 downto 0) := x"0841";
    constant C_CYAN   : std_logic_vector(15 downto 0) := x"07FF";


    ------------------------------------------------
    -- CIRCLE HALF WIDTH
    ------------------------------------------------

    function circle_half_width(dy : integer) return integer is
    begin
        case dy is
            when 0        => return 35;
            when 1 to 8   => return 34;
            when 9 to 11  => return 33;
            when 12 to 14 => return 32;
            when 15 to 16 => return 31;
            when 17 to 18 => return 30;
            when 19       => return 29;
            when 20 to 21 => return 28;
            when 22       => return 27;
            when 23       => return 26;
            when 24       => return 25;
            when 25       => return 24;
            when 26       => return 23;
            when 27       => return 22;
            when 28       => return 21;
            when 29       => return 19;
            when 30       => return 18;
            when 31       => return 16;
            when 32       => return 14;
            when 33       => return 11;
            when 34       => return 8;
            when 35       => return 0;
            when others   => return -1;
        end case;
    end function;


    ------------------------------------------------
    -- TRIANGLE HALF WIDTH
    -- Equivalent to floor(dy * 5 / 12)
    ------------------------------------------------

    function triangle_half_width(dy : integer) return integer is
    begin
        case dy is
            when 0 to 2     => return 0;
            when 3 to 4     => return 1;
            when 5 to 7     => return 2;
            when 8 to 9     => return 3;
            when 10 to 11   => return 4;
            when 12 to 14   => return 5;
            when 15 to 16   => return 6;
            when 17 to 19   => return 7;
            when 20 to 21   => return 8;
            when 22 to 23   => return 9;
            when 24 to 26   => return 10;
            when 27 to 28   => return 11;
            when 29 to 31   => return 12;
            when 32 to 33   => return 13;
            when 34 to 35   => return 14;
            when 36 to 38   => return 15;
            when 39 to 40   => return 16;
            when 41 to 43   => return 17;
            when 44 to 45   => return 18;
            when 46 to 47   => return 19;
            when 48 to 50   => return 20;
            when 51 to 52   => return 21;
            when 53 to 55   => return 22;
            when 56 to 57   => return 23;
            when 58 to 59   => return 24;
            when 60 to 62   => return 25;
            when 63 to 64   => return 26;
            when 65 to 67   => return 27;
            when 68 to 69   => return 28;
            when 70 to 71   => return 29;
            when 72 to 74   => return 30;
            when 75 to 76   => return 31;
            when 77 to 79   => return 32;
            when 80 to 81   => return 33;
            when 82 to 83   => return 34;
            when 84 to 86   => return 35;
            when 87 to 88   => return 36;
            when 89 to 91   => return 37;
            when 92 to 93   => return 38;
            when 94 to 95   => return 39;
            when 96 to 98   => return 40;
            when 99 to 100  => return 41;
            when 101 to 103 => return 42;
            when 104 to 105 => return 43;
            when 106 to 107 => return 44;
            when 108 to 110 => return 45;
            when 111 to 112 => return 46;
            when 113 to 115 => return 47;
            when 116 to 117 => return 48;
            when 118 to 119 => return 49;
            when 120        => return 50;
            when others     => return -1;
        end case;
    end function;


    ------------------------------------------------
    -- OPTIMIZED TEXT PIXEL
    --
    -- KHONG DUNG:
    --   (px-x) / scale
    --   scaled_x / 6
    --
    -- SCALE THUC TE:
    --   1, 2, 3
    ------------------------------------------------

    function text_pixel(
        txt   : string;
        x     : integer;
        y     : integer;
        px    : integer;
        py    : integer;
        scale : integer
    ) return boolean is

        variable rel_x      : integer;
        variable rel_y      : integer;
        variable char_index : integer;
        variable local_x    : integer;
        variable local_y    : integer;

        variable row_bits : std_logic_vector(4 downto 0);

    begin

        ------------------------------------------------
        -- SCALE KHONG HOP LE
        ------------------------------------------------

        if scale <= 0 then
            return false;
        end if;


        ------------------------------------------------
        -- KIEM TRA VUNG TEXT
        ------------------------------------------------

        if px < x then
            return false;
        end if;

        if py < y then
            return false;
        end if;

        if px >= x + txt'length * 6 * scale then
            return false;
        end if;

        if py >= y + 7 * scale then
            return false;
        end if;


        ------------------------------------------------
        -- TOA DO TUONG DOI
        ------------------------------------------------

        rel_x := px - x;
        rel_y := py - y;


        ------------------------------------------------
        -- SCALE = 2
        ------------------------------------------------

        if scale = 2 then

            ------------------------------------------------
            -- CHARACTER INDEX
            -- WIDTH MOT KY TU = 12 PIXEL
            ------------------------------------------------

            if rel_x < 12 then
                char_index := 0;

            elsif rel_x < 24 then
                char_index := 1;

            elsif rel_x < 36 then
                char_index := 2;

            elsif rel_x < 48 then
                char_index := 3;

            elsif rel_x < 60 then
                char_index := 4;

            elsif rel_x < 72 then
                char_index := 5;

            elsif rel_x < 84 then
                char_index := 6;

            elsif rel_x < 96 then
                char_index := 7;

            elsif rel_x < 108 then
                char_index := 8;

            elsif rel_x < 120 then
                char_index := 9;

            elsif rel_x < 132 then
                char_index := 10;

            elsif rel_x < 144 then
                char_index := 11;

            elsif rel_x < 156 then
                char_index := 12;

            elsif rel_x < 168 then
                char_index := 13;

            elsif rel_x < 180 then
                char_index := 14;

            elsif rel_x < 192 then
                char_index := 15;

            elsif rel_x < 204 then
                char_index := 16;

            elsif rel_x < 216 then
                char_index := 17;

            elsif rel_x < 228 then
                char_index := 18;

            elsif rel_x < 240 then
                char_index := 19;

            elsif rel_x < 252 then
                char_index := 20;

            else
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL X
            ------------------------------------------------

            local_x := rel_x - char_index * 12;

            if local_x < 2 then
                local_x := 0;

            elsif local_x < 4 then
                local_x := 1;

            elsif local_x < 6 then
                local_x := 2;

            elsif local_x < 8 then
                local_x := 3;

            elsif local_x < 10 then
                local_x := 4;

            else
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL Y
            ------------------------------------------------

            if rel_y < 2 then
                local_y := 0;

            elsif rel_y < 4 then
                local_y := 1;

            elsif rel_y < 6 then
                local_y := 2;

            elsif rel_y < 8 then
                local_y := 3;

            elsif rel_y < 10 then
                local_y := 4;

            elsif rel_y < 12 then
                local_y := 5;

            elsif rel_y < 14 then
                local_y := 6;

            else
                return false;
            end if;


        ------------------------------------------------
        -- SCALE = 3
        ------------------------------------------------

        elsif scale = 3 then

            ------------------------------------------------
            -- CHARACTER WIDTH = 18 PIXEL
            ------------------------------------------------

            if rel_x < 18 then
                char_index := 0;

            elsif rel_x < 36 then
                char_index := 1;

            elsif rel_x < 54 then
                char_index := 2;

            elsif rel_x < 72 then
                char_index := 3;

            elsif rel_x < 90 then
                char_index := 4;

            elsif rel_x < 108 then
                char_index := 5;

            elsif rel_x < 126 then
                char_index := 6;

            elsif rel_x < 144 then
                char_index := 7;

            elsif rel_x < 162 then
                char_index := 8;

            elsif rel_x < 180 then
                char_index := 9;

            elsif rel_x < 198 then
                char_index := 10;

            elsif rel_x < 216 then
                char_index := 11;

            elsif rel_x < 234 then
                char_index := 12;

            elsif rel_x < 252 then
                char_index := 13;

            elsif rel_x < 270 then
                char_index := 14;

            elsif rel_x < 288 then
                char_index := 15;

            elsif rel_x < 306 then
                char_index := 16;

            elsif rel_x < 324 then
                char_index := 17;

            elsif rel_x < 342 then
                char_index := 18;

            elsif rel_x < 360 then
                char_index := 19;

            else
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL X
            ------------------------------------------------

            local_x := rel_x - char_index * 18;

            if local_x < 3 then
                local_x := 0;

            elsif local_x < 6 then
                local_x := 1;

            elsif local_x < 9 then
                local_x := 2;

            elsif local_x < 12 then
                local_x := 3;

            elsif local_x < 15 then
                local_x := 4;

            else
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL Y
            ------------------------------------------------

            if rel_y < 3 then
                local_y := 0;

            elsif rel_y < 6 then
                local_y := 1;

            elsif rel_y < 9 then
                local_y := 2;

            elsif rel_y < 12 then
                local_y := 3;

            elsif rel_y < 15 then
                local_y := 4;

            elsif rel_y < 18 then
                local_y := 5;

            elsif rel_y < 21 then
                local_y := 6;

            else
                return false;
            end if;


        ------------------------------------------------
        -- SCALE = 1
        ------------------------------------------------

        elsif scale = 1 then

            ------------------------------------------------
            -- CHARACTER WIDTH = 6 PIXEL
            ------------------------------------------------

            if rel_x < 6 then
                char_index := 0;

            elsif rel_x < 12 then
                char_index := 1;

            elsif rel_x < 18 then
                char_index := 2;

            elsif rel_x < 24 then
                char_index := 3;

            elsif rel_x < 30 then
                char_index := 4;

            elsif rel_x < 36 then
                char_index := 5;

            elsif rel_x < 42 then
                char_index := 6;

            elsif rel_x < 48 then
                char_index := 7;

            elsif rel_x < 54 then
                char_index := 8;

            elsif rel_x < 60 then
                char_index := 9;

            elsif rel_x < 66 then
                char_index := 10;

            elsif rel_x < 72 then
                char_index := 11;

            elsif rel_x < 78 then
                char_index := 12;

            elsif rel_x < 84 then
                char_index := 13;

            elsif rel_x < 90 then
                char_index := 14;

            elsif rel_x < 96 then
                char_index := 15;

            elsif rel_x < 102 then
                char_index := 16;

            elsif rel_x < 108 then
                char_index := 17;

            elsif rel_x < 114 then
                char_index := 18;

            elsif rel_x < 120 then
                char_index := 19;

            elsif rel_x < 126 then
                char_index := 20;

            else
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL X
            ------------------------------------------------

            local_x := rel_x - char_index * 6;

            if local_x > 4 then
                return false;
            end if;


            ------------------------------------------------
            -- LOCAL Y
            ------------------------------------------------

            if rel_y < 1 then
                local_y := 0;

            elsif rel_y < 2 then
                local_y := 1;

            elsif rel_y < 3 then
                local_y := 2;

            elsif rel_y < 4 then
                local_y := 3;

            elsif rel_y < 5 then
                local_y := 4;

            elsif rel_y < 6 then
                local_y := 5;

            elsif rel_y < 7 then
                local_y := 6;

            else
                return false;
            end if;


        else

            return false;

        end if;


        ------------------------------------------------
        -- KIEM TRA CHARACTER
        ------------------------------------------------

        if char_index < 0 or
           char_index >= txt'length then

            return false;

        end if;


        ------------------------------------------------
        -- FONT LOOKUP
        ------------------------------------------------

        row_bits := glyph_row(
            txt(txt'low + char_index),
            local_y
        );


        ------------------------------------------------
        -- FONT 5x7
        ------------------------------------------------

        case local_x is

            when 0 =>
                return row_bits(4) = '1';

            when 1 =>
                return row_bits(3) = '1';

            when 2 =>
                return row_bits(2) = '1';

            when 3 =>
                return row_bits(1) = '1';

            when 4 =>
                return row_bits(0) = '1';

            when others =>
                return false;

        end case;

    end function;


    ------------------------------------------------
    -- BASE STAGE 0..4
    ------------------------------------------------

    function draw_pixel_base_stage(
        px            : integer;
        py            : integer;
        menu_value    : std_logic_vector(1 downto 0);
        page_value    : std_logic_vector(1 downto 0);
        current_color : std_logic_vector(15 downto 0);
        base_stage    : integer
    ) return std_logic_vector is

        variable color  : std_logic_vector(15 downto 0);
        variable dx     : integer;
        variable dy     : integer;
        variable half_w : integer;
        variable tri_w  : integer;

    begin

        color := current_color;

        case base_stage is

            ------------------------------------------------
            -- STAGE 0: MAIN MENU
            ------------------------------------------------

            when 0 =>

                if page_value = "00" then

                    if px >= 15 and px <= 225 and
                       py >= 35 and py <= 285 then

                        if px = 15 or px = 225 or
                           py = 35 or py = 285 then

                            color := C_CYAN;

                        end if;

                    end if;


                    if menu_value = "01" then

                        if px >= 35 and px <= 205 and
                           py >= 105 and py <= 145 then

                            color := x"2104";

                        end if;

                    elsif menu_value = "10" then

                        if px >= 35 and px <= 205 and
                           py >= 160 and py <= 200 then

                            color := x"2104";

                        end if;

                    elsif menu_value = "11" then

                        if px >= 35 and px <= 205 and
                           py >= 215 and py <= 255 then

                            color := x"2104";

                        end if;

                    end if;

                end if;


            ------------------------------------------------
            -- STAGE 1: RED / GREEN
            ------------------------------------------------

            when 1 =>

                if page_value = "01" then

                    if px >= 15 and px <= 105 and
                       py >= 60 and py <= 115 then

                        color := C_RED;

                    end if;


                    if px >= 135 and px <= 210 and
                       py >= 50 and py <= 125 then

                        color := C_GREEN;

                    end if;

                end if;


            ------------------------------------------------
            -- STAGE 2: BLUE CIRCLE
            ------------------------------------------------

            when 2 =>

                if page_value = "01" then

                    dx := px - 60;
                    dy := py - 205;

                    if dy < 0 then
                        dy := -dy;
                    end if;

                    half_w := circle_half_width(dy);

                    if half_w >= 0 then

                        if dx >= -half_w and
                           dx <= half_w then

                            color := C_BLUE;

                        end if;

                    end if;

                end if;


            ------------------------------------------------
            -- STAGE 3: YELLOW TRIANGLE
            ------------------------------------------------

            when 3 =>

                if page_value = "01" then

                    if py >= 155 and py <= 275 then

                        dy := py - 155;

                        tri_w := triangle_half_width(dy);

                        if tri_w >= 0 then

                            if px >= 175 - tri_w and
                               px <= 175 + tri_w then

                                color := C_YELLOW;

                            end if;

                        end if;

                    end if;

                end if;


            ------------------------------------------------
            -- STAGE 4: COLOR BLOCKS
            ------------------------------------------------

            when 4 =>

                if page_value = "10" then

                    if px >= 25 and px <= 105 and
                       py >= 55 and py <= 115 then

                        color := C_RED;

                    end if;


                    if px >= 135 and px <= 215 and
                       py >= 55 and py <= 115 then

                        color := C_GREEN;

                    end if;


                    if px >= 25 and px <= 105 and
                       py >= 130 and py <= 190 then

                        color := C_BLUE;

                    end if;


                    if px >= 135 and px <= 215 and
                       py >= 130 and py <= 190 then

                        color := C_YELLOW;

                    end if;


                    if px >= 25 and px <= 105 and
                       py >= 205 and py <= 265 then

                        color := C_WHITE;

                    end if;


                    if px >= 135 and px <= 215 and
                       py >= 205 and py <= 265 then

                        color := C_BLACK;

                    end if;

                end if;


            when others =>
                null;

        end case;

        return color;

    end function;


    ------------------------------------------------
    -- TEXT STAGE 0..6
    ------------------------------------------------

    function draw_pixel_text_stage(
        px            : integer;
        py            : integer;
        menu_value    : std_logic_vector(1 downto 0);
        page_value    : std_logic_vector(1 downto 0);
        current_color : std_logic_vector(15 downto 0);
        text_stage    : integer
    ) return std_logic_vector is

        variable color : std_logic_vector(15 downto 0);

    begin

        color := current_color;


        ------------------------------------------------
        -- MAIN MENU
        ------------------------------------------------

        if page_value = "00" then

            case text_stage is

                when 0 =>

                    if text_pixel(
                        "MAIN MENU",
                        48,
                        55,
                        px,
                        py,
                        3
                    ) then

                        color := C_WHITE;

                    end if;


                when 1 =>

                    if menu_value = "01" then

                        if text_pixel(
                            ">",
                            45,
                            115,
                            px,
                            py,
                            3
                        ) then

                            color := C_YELLOW;

                        end if;

                    end if;


                when 2 =>

                    if text_pixel(
                        "DRAW",
                        75,
                        115,
                        px,
                        py,
                        2
                    ) then

                        if menu_value = "01" then
                            color := C_YELLOW;
                        else
                            color := C_WHITE;
                        end if;

                    end if;


                when 3 =>

                    if menu_value = "10" then

                        if text_pixel(
                            ">",
                            45,
                            170,
                            px,
                            py,
                            3
                        ) then

                            color := C_YELLOW;

                        end if;

                    end if;


                when 4 =>

                    if text_pixel(
                        "COLOR",
                        75,
                        170,
                        px,
                        py,
                        2
                    ) then

                        if menu_value = "10" then
                            color := C_YELLOW;
                        else
                            color := C_WHITE;
                        end if;

                    end if;


                when 5 =>

                    if menu_value = "11" then

                        if text_pixel(
                            ">",
                            45,
                            225,
                            px,
                            py,
                            3
                        ) then

                            color := C_YELLOW;

                        end if;

                    end if;


                when 6 =>

                    if text_pixel(
                        "INFORMATION",
                        75,
                        225,
                        px,
                        py,
                        2
                    ) then

                        if menu_value = "11" then
                            color := C_YELLOW;
                        else
                            color := C_WHITE;
                        end if;

                    end if;


                when others =>
                    null;

            end case;


        ------------------------------------------------
        -- DRAW PAGE
        ------------------------------------------------

        elsif page_value = "01" then

            case text_stage is

                when 0 =>

                    if text_pixel(
                        "DRAW",
                        75,
                        12,
                        px,
                        py,
                        3
                    ) then

                        color := C_WHITE;

                    end if;


                when 1 =>

                    if text_pixel(
                        "BTN3: BACK",
                        55,
                        290,
                        px,
                        py,
                        2
                    ) then

                        color := C_WHITE;

                    end if;


                when others =>
                    null;

            end case;


        ------------------------------------------------
        -- COLOR PAGE
        ------------------------------------------------

        elsif page_value = "10" then

            case text_stage is

                when 0 =>

                    if text_pixel(
                        "COLOR",
                        75,
                        12,
                        px,
                        py,
                        3
                    ) then

                        color := C_WHITE;

                    end if;


                when 1 =>

                    if text_pixel(
                        "BTN3: BACK",
                        55,
                        290,
                        px,
                        py,
                        2
                    ) then

                        color := C_WHITE;

                    end if;


                when others =>
                    null;

            end case;


        ------------------------------------------------
        -- INFORMATION PAGE
        ------------------------------------------------

        elsif page_value = "11" then

            case text_stage is

                when 0 =>

                    if text_pixel(
                        "INFORMATION",
                        18,
                        25,
                        px,
                        py,
                        2
                    ) then

                        color := C_YELLOW;

                    end if;


                when 1 =>

                    if text_pixel(
                        "TFT LCD",
                        45,
                        85,
                        px,
                        py,
                        3
                    ) then

                        color := C_WHITE;

                    end if;


                when 2 =>

                    if text_pixel(
                        "ILI9341",
                        45,
                        125,
                        px,
                        py,
                        3
                    ) then

                        color := C_CYAN;

                    end if;


                when 3 =>

                    if text_pixel(
                        "240X320",
                        45,
                        165,
                        px,
                        py,
                        3
                    ) then

                        color := C_WHITE;

                    end if;


                when 4 =>

                    if text_pixel(
                        "SPI MODE",
                        45,
                        205,
                        px,
                        py,
                        3
                    ) then

                        color := C_GREEN;

                    end if;


                when 5 =>

                    if text_pixel(
                        "FPGA A7",
                        45,
                        245,
                        px,
                        py,
                        3
                    ) then

                        color := C_YELLOW;

                    end if;


                when 6 =>

                    if text_pixel(
                        "BTN3: BACK",
                        55,
                        290,
                        px,
                        py,
                        2
                    ) then

                        color := C_WHITE;

                    end if;


                when others =>
                    null;

            end case;

        end if;

        return color;

    end function;


    ------------------------------------------------
    -- COMPATIBILITY: DRAW BASE
    ------------------------------------------------

    function draw_pixel_base(
        px         : integer;
        py         : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0)
    ) return std_logic_vector is

        variable color : std_logic_vector(15 downto 0);

    begin

        color := C_BG;

        for i in 0 to 4 loop

            color := draw_pixel_base_stage(
                px,
                py,
                menu_value,
                page_value,
                color,
                i
            );

        end loop;

        return color;

    end function;


    ------------------------------------------------
    -- COMPATIBILITY: DRAW TEXT
    ------------------------------------------------

    function draw_pixel_text(
        px         : integer;
        py         : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0);
        base_color : std_logic_vector(15 downto 0)
    ) return std_logic_vector is

        variable color : std_logic_vector(15 downto 0);

    begin

        color := base_color;

        for i in 0 to 6 loop

            color := draw_pixel_text_stage(
                px,
                py,
                menu_value,
                page_value,
                color,
                i
            );

        end loop;

        return color;

    end function;


    ------------------------------------------------
    -- COMPATIBILITY: DRAW PIXEL
    ------------------------------------------------

    function draw_pixel(
        index      : integer;
        menu_value : std_logic_vector(1 downto 0);
        page_value : std_logic_vector(1 downto 0)
    ) return std_logic_vector is

        variable px    : integer;
        variable py    : integer;
        variable color : std_logic_vector(15 downto 0);

    begin

        px := index mod 240;
        py := index / 240;


        color := draw_pixel_base(
            px,
            py,
            menu_value,
            page_value
        );


        return draw_pixel_text(
            px,
            py,
            menu_value,
            page_value,
            color
        );

    end function;

end package body menu_display_pkg;