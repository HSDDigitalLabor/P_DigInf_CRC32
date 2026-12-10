library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bram_crc32_controller is
    generic (
        ADDR_WIDTH : integer := 16;    -- 16 Bit -> bis 65.536 Bytes
        DATA_BYTES : integer := 49208  -- Exakte Dateigröße von Red_Apple_128px.bmp in Bytes
    );
    port (
        clk            : in  std_logic;
        rst            : in  std_logic;

        -- Xilinx Block Memory Generator (8 Bit Breite, 1 Takt Latenz)
        bram_en        : out std_logic;
        bram_addr      : out std_logic_vector(ADDR_WIDTH - 1 downto 0);
        bram_dout      : in  std_logic_vector(7 downto 0);

        -- Externe Anbindung an crc32_core im Block Design
        crc_clear      : out std_logic;
        crc_data_in    : out std_logic_vector(7 downto 0);
        crc_data_valid : out std_logic;
        crc_ready      : in  std_logic;
        crc_in         : in  std_logic_vector(31 downto 0);

        -- Ergebnis & Zeitmessung
        crc_out        : out std_logic_vector(31 downto 0);
        done           : out std_logic;
        cycle_cnt      : out std_logic_vector(31 downto 0)
    );
end entity bram_crc32_controller;

architecture rtl of bram_crc32_controller is

    type state_t is (S_START, S_BRAM_WAIT, S_SEND, S_WAIT_ACK, S_WAIT_DONE, S_DONE);
    signal state : state_t := S_START;

    signal addr_cnt      : unsigned(ADDR_WIDTH - 1 downto 0) := (others => '0');
    signal cyc_reg       : unsigned(31 downto 0) := (others => '0');
    signal measuring     : std_logic := '0';
    signal crc_clear_reg : std_logic := '0';
    signal crc_valid_reg : std_logic := '0';

begin

    bram_addr      <= std_logic_vector(addr_cnt);
    cycle_cnt      <= std_logic_vector(cyc_reg);
    crc_clear      <= crc_clear_reg;
    crc_data_in    <= bram_dout;
    crc_data_valid <= crc_valid_reg;
    crc_out        <= crc_in;

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                state         <= S_START;
                addr_cnt      <= (others => '0');
                cyc_reg       <= (others => '0');
                measuring     <= '0';
                bram_en       <= '0';
                crc_clear_reg <= '0';
                crc_valid_reg <= '0';
                done          <= '0';

            else
                -- Standardmäßig 1-Takt-Pulse zurücksetzen
                crc_clear_reg <= '0';
                crc_valid_reg <= '0';

                -- Taktzählung ab dem ersten aktiven Takt nach dem Reset bis zum Abschluss
                if state = S_START then
                    cyc_reg   <= to_unsigned(1, 32);
                    measuring <= '1';
                elsif measuring = '1' then
                    cyc_reg <= cyc_reg + 1;
                    if state = S_WAIT_DONE and crc_ready = '1' then
                        measuring <= '0';
                    end if;
                end if;

                case state is

                    -- Direkt nach Reset: CRC zurücksetzen und ersten BRAM-Zugriff starten
                    when S_START =>
                        done          <= '0';
                        addr_cnt      <= (others => '0');
                        crc_clear_reg <= '1';
                        bram_en       <= '1';
                        state         <= S_BRAM_WAIT;

                    -- 1 Takt BRAM-Leselatenz abwarten
                    when S_BRAM_WAIT =>
                        state <= S_SEND;

                    -- Byte an externen CRC-Core übergeben, sobald dieser bereit ist
                    when S_SEND =>
                        if crc_ready = '1' then
                            crc_valid_reg <= '1';
                            state         <= S_WAIT_ACK;
                        end if;

                    -- Core übernimmt Byte in diesem Takt; nächste Adresse anlegen
                    when S_WAIT_ACK =>
                        if addr_cnt = to_unsigned(DATA_BYTES - 1, ADDR_WIDTH) then
                            state <= S_WAIT_DONE;
                        else
                            addr_cnt <= addr_cnt + 1;
                            state    <= S_BRAM_WAIT;
                        end if;

                    -- Warten bis das letzte Byte fertig geschoben wurde
                    when S_WAIT_DONE =>
                        if crc_ready = '1' then
                            bram_en <= '0';
                            state   <= S_DONE;
                        end if;

                    -- Hält Ergebnis und Taktzahl bis zum nächsten Reset
                    when S_DONE =>
                        done <= '1';

                end case;
            end if;
        end if;
    end process;

end architecture rtl;