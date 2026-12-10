library ieee;
use ieee.std_logic_1164.all;

entity crc32_fast_core is
    port (
        clk         in  std_logic;
        rst         in  std_logic;
        clear       in  std_logic;  -- Setzt CRC-Register auf 0 zurueck
        data_in     in  std_logic_vector(7 downto 0);
        data_valid  in  std_logic;  -- 1 Takt High, um Byte zu verarbeiten
        ready       out std_logic;  -- '1', wenn bereit fuer naechstes Byte
        crc_out     out std_logic_vector(31 downto 0)
    );
end entity crc32_fast_core;

architecture rtl of crc32_fast_core is

    constant CRC_POLY  std_logic_vector(31 downto 0) = x04C11DB7;

    signal crc_reg  std_logic_vector(31 downto 0) = (others = '0');

    -- Berechnet kombinatorisch den neuen CRC-32-Zustand nach 1 Byte (MSB zuerst)
    function crc32_fast_core_step_byte(
        crc_in   std_logic_vector(31 downto 0);
        byte_in  std_logic_vector(7 downto 0);
        poly     std_logic_vector(31 downto 0)
    ) return std_logic_vector is
        variable c         std_logic_vector(31 downto 0);
        variable feedback  std_logic;
    begin
        c = crc_in;
        for i in 7 downto 0 loop
            feedback = c(31) xor byte_in(i);
            c = c(30 downto 0) & '0';
            if feedback = '1' then
                c = c xor poly;
            end if;
        end loop;
        return c;
    end function crc32_fast_core_step_byte;

begin

    -- Verarbeitet 1 Byte pro Taktzyklus und ist daher dauerhaft aufnahmebereit
    ready   = '1';
    crc_out = crc_reg;

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' or clear = '1' then
                crc_reg = (others = '0');
            elsif data_valid = '1' then
                crc_reg = crc32_fast_core_step_byte(crc_reg, data_in, CRC_POLY);
            end if;
        end if;
    end process;

end architecture rtl;