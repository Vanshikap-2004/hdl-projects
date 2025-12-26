library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FIFO8x9 is
   port(
      clk, rst:      in std_logic;
      RdPtrClr, WrPtrClr: in std_logic;    
      RdInc, WrInc:  in std_logic;
      DataIn:        in std_logic_vector(8 downto 0);
      DataOut:       out std_logic_vector(8 downto 0);
      rden, wren:    in std_logic
   );
end entity FIFO8x9;

architecture RTL of FIFO8x9 is
   -- signal declarations
   type fifo_array is array(7 downto 0) of std_logic_vector(8 downto 0);
   signal fifo: fifo_array;
   signal wrptr, rdptr: unsigned(2 downto 0);
begin

   process(clk)
   begin
      if rising_edge(clk) then
         -- Reset pointers
         if rst = '1' then
            wrptr <= (others => '0');
            rdptr <= (others => '0');
         else
            -- Write pointer control
            if WrPtrClr = '1' then
               wrptr <= (others => '0');
            elsif WrInc = '1' then
               wrptr <= wrptr + 1;
            end if;

            -- Read pointer control
            if RdPtrClr = '1' then
               rdptr <= (others => '0');
            elsif RdInc = '1' then
               rdptr <= rdptr + 1;
            end if;

            -- Write operation
            if wren = '1' then
               fifo(to_integer(wrptr)) <= DataIn;
            end if;
         end if;
      end if;
   end process;

   -- Output logic: High impedance if not reading
   DataOut <= fifo(to_integer(rdptr)) when rden = '1' else (others => 'Z');

end RTL;

