

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package font_5x7_pkg is

    function get_char_row(
        c   : character;
        row : integer
    ) return std_logic_vector;

    function glyph_row(
        c   : character;
        row : integer
    ) return std_logic_vector;

end package font_5x7_pkg;


package body font_5x7_pkg is

    function get_char_row(
        c   : character;
        row : integer
    ) return std_logic_vector is
    begin

        if row < 0 or row > 6 then
            return "00000";
        end if;

        case c is

            when 'A' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "11111";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'B' =>
                case row is
                    when 0 => return "11110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "11110";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when 'C' =>
                case row is
                    when 0 => return "01111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "10000";
                    when 4 => return "10000";
                    when 5 => return "10000";
                    when 6 => return "01111";
                    when others => return "00000";
                end case;

            when 'D' =>
                case row is
                    when 0 => return "11110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10001";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when 'E' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "11110";
                    when 4 => return "10000";
                    when 5 => return "10000";
                    when 6 => return "11111";
                    when others => return "00000";
                end case;

            when 'F' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "11110";
                    when 4 => return "10000";
                    when 5 => return "10000";
                    when 6 => return "10000";
                    when others => return "00000";
                end case;

            when 'G' =>
                case row is
                    when 0 => return "01111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "10111";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "01111";
                    when others => return "00000";
                end case;

            when 'H' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "11111";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'I' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "00100";
                    when 2 => return "00100";
                    when 3 => return "00100";
                    when 4 => return "00100";
                    when 5 => return "00100";
                    when 6 => return "11111";
                    when others => return "00000";
                end case;

            when 'J' =>
                case row is
                    when 0 => return "00111";
                    when 1 => return "00010";
                    when 2 => return "00010";
                    when 3 => return "00010";
                    when 4 => return "10010";
                    when 5 => return "10010";
                    when 6 => return "01100";
                    when others => return "00000";
                end case;

            when 'K' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10010";
                    when 2 => return "10100";
                    when 3 => return "11000";
                    when 4 => return "10100";
                    when 5 => return "10010";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'L' =>
                case row is
                    when 0 => return "10000";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "10000";
                    when 4 => return "10000";
                    when 5 => return "10000";
                    when 6 => return "11111";
                    when others => return "00000";
                end case;

            when 'M' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "11011";
                    when 2 => return "10101";
                    when 3 => return "10101";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'N' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "11001";
                    when 2 => return "10101";
                    when 3 => return "10011";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'O' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10001";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when 'P' =>
                case row is
                    when 0 => return "11110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "11110";
                    when 4 => return "10000";
                    when 5 => return "10000";
                    when 6 => return "10000";
                    when others => return "00000";
                end case;

            when 'Q' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10001";
                    when 4 => return "10101";
                    when 5 => return "10010";
                    when 6 => return "01101";
                    when others => return "00000";
                end case;

            when 'R' =>
                case row is
                    when 0 => return "11110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "11110";
                    when 4 => return "10100";
                    when 5 => return "10010";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'S' =>
                case row is
                    when 0 => return "01111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "01110";
                    when 4 => return "00001";
                    when 5 => return "00001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when 'T' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "00100";
                    when 2 => return "00100";
                    when 3 => return "00100";
                    when 4 => return "00100";
                    when 5 => return "00100";
                    when 6 => return "00100";
                    when others => return "00000";
                end case;

            when 'U' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10001";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when 'V' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10001";
                    when 4 => return "10001";
                    when 5 => return "01010";
                    when 6 => return "00100";
                    when others => return "00000";
                end case;

            when 'W' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "10101";
                    when 4 => return "10101";
                    when 5 => return "10101";
                    when 6 => return "01010";
                    when others => return "00000";
                end case;

            when 'X' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "01010";
                    when 3 => return "00100";
                    when 4 => return "01010";
                    when 5 => return "10001";
                    when 6 => return "10001";
                    when others => return "00000";
                end case;

            when 'Y' =>
                case row is
                    when 0 => return "10001";
                    when 1 => return "10001";
                    when 2 => return "01010";
                    when 3 => return "00100";
                    when 4 => return "00100";
                    when 5 => return "00100";
                    when 6 => return "00100";
                    when others => return "00000";
                end case;

            when 'Z' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "00001";
                    when 2 => return "00010";
                    when 3 => return "00100";
                    when 4 => return "01000";
                    when 5 => return "10000";
                    when 6 => return "11111";
                    when others => return "00000";
                end case;

            when '0' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10011";
                    when 3 => return "10101";
                    when 4 => return "11001";
                    when 5 => return "10001";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when '1' =>
                case row is
                    when 0 => return "00100";
                    when 1 => return "01100";
                    when 2 => return "00100";
                    when 3 => return "00100";
                    when 4 => return "00100";
                    when 5 => return "00100";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when '2' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "00001";
                    when 3 => return "00010";
                    when 4 => return "00100";
                    when 5 => return "01000";
                    when 6 => return "11111";
                    when others => return "00000";
                end case;

            when '3' =>
                case row is
                    when 0 => return "11110";
                    when 1 => return "00001";
                    when 2 => return "00001";
                    when 3 => return "01110";
                    when 4 => return "00001";
                    when 5 => return "00001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when '4' =>
                case row is
                    when 0 => return "00010";
                    when 1 => return "00110";
                    when 2 => return "01010";
                    when 3 => return "10010";
                    when 4 => return "11111";
                    when 5 => return "00010";
                    when 6 => return "00010";
                    when others => return "00000";
                end case;

            when '5' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "11110";
                    when 4 => return "00001";
                    when 5 => return "00001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when '6' =>
                case row is
                    when 0 => return "01111";
                    when 1 => return "10000";
                    when 2 => return "10000";
                    when 3 => return "11110";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when '7' =>
                case row is
                    when 0 => return "11111";
                    when 1 => return "00001";
                    when 2 => return "00010";
                    when 3 => return "00100";
                    when 4 => return "01000";
                    when 5 => return "01000";
                    when 6 => return "01000";
                    when others => return "00000";
                end case;

            when '8' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "01110";
                    when 4 => return "10001";
                    when 5 => return "10001";
                    when 6 => return "01110";
                    when others => return "00000";
                end case;

            when '9' =>
                case row is
                    when 0 => return "01110";
                    when 1 => return "10001";
                    when 2 => return "10001";
                    when 3 => return "01111";
                    when 4 => return "00001";
                    when 5 => return "00001";
                    when 6 => return "11110";
                    when others => return "00000";
                end case;

            when ':' =>
                case row is
                    when 0 => return "00000";
                    when 1 => return "00100";
                    when 2 => return "00100";
                    when 3 => return "00000";
                    when 4 => return "00000";
                    when 5 => return "00100";
                    when 6 => return "00100";
                    when others => return "00000";
                end case;

            when ' ' =>
                return "00000";

            when '>' =>
                case row is
                    when 0 => return "10000";
                    when 1 => return "01000";
                    when 2 => return "00100";
                    when 3 => return "00010";
                    when 4 => return "00100";
                    when 5 => return "01000";
                    when 6 => return "10000";
                    when others => return "00000";
                end case;

            when '-' =>
                case row is
                    when 0 => return "00000";
                    when 1 => return "00000";
                    when 2 => return "00000";
                    when 3 => return "11111";
                    when 4 => return "00000";
                    when 5 => return "00000";
                    when 6 => return "00000";
                    when others => return "00000";
                end case;

            when others =>
                return "00000";

        end case;

    end function;


    ------------------------------------------------
    -- HAM TUONG THICH VOI CODE CU
    ------------------------------------------------
    function glyph_row(
        c   : character;
        row : integer
    ) return std_logic_vector is
    begin
        return get_char_row(c, row);
    end function;

end package body font_5x7_pkg;
