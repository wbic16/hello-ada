-- Ada 2022 Lesson 02: Strong Typing
-- This is where Ada gets interesting. Types are MUCH stronger than Rust.
-- You can define a type that only allows values in a specific range,
-- and the compiler (or runtime) enforces it automatically.

with Ada.Text_IO; use Ada.Text_IO;

procedure Types is

   -- Constrained integer types — the range is part of the type
   type Percentage  is range 0 .. 100;
   type Temperature is range -273 .. 10_000;  -- Kelvin floor
   type Channel_ID  is range 1 .. 999;        -- LMR channels

   -- Named subtypes — same type, narrower range
   subtype Safe_Temp is Temperature range 0 .. 100;

   -- Enumeration types
   type Day is (Mon, Tue, Wed, Thu, Fri, Sat, Sun);
   type Color is (Red, Green, Blue);

   -- Modular types (wrapping arithmetic — useful for crypto, checksums)
   type Byte   is mod 256;
   type Word16 is mod 65_536;

   -- Floating point with precision guarantee
   type Precise_Float is digits 15;  -- at least 15 significant digits

   -- Fixed point (exact decimal — finance, radio frequency)
   type Frequency_MHz is delta 0.001 range 0.0 .. 10_000.0;

   -- Variables
   P  : Percentage  := 75;
   T  : Temperature := -10;
   Ch : Channel_ID  := 155;
   D  : Day         := Wed;
   B  : Byte        := 200;
   F  : Frequency_MHz := 156.800;  -- VHF channel 16

begin
   Put_Line ("Percentage: " & P'Image);
   Put_Line ("Temperature: " & T'Image);
   Put_Line ("Channel: " & Ch'Image);
   Put_Line ("Day: " & D'Image);         -- prints "WED"
   Put_Line ("Byte: " & B'Image);
   Put_Line ("Frequency: " & F'Image);

   -- Modular arithmetic wraps silently
   B := B + 100;   -- 200 + 100 = 300 mod 256 = 44 (no overflow exception)
   Put_Line ("Byte after +100: " & B'Image);

   -- Type attributes
   Put_Line ("Day'First: " & Day'First'Image);  -- MON
   Put_Line ("Day'Last:  " & Day'Last'Image);   -- SUN
   Put_Line ("Day'Succ(Wed): " & Day'Succ(Wed)'Image);  -- THU
   Put_Line ("Percentage'Range: " & Percentage'First'Image
             & " .." & Percentage'Last'Image);

   -- This would raise Constraint_Error at runtime:
   -- P := 101;  -- 101 is out of range 0..100

   -- Type conversion is EXPLICIT — no implicit coercion
   declare
      I : Integer    := 42;
      P2 : Percentage := Percentage (I);  -- explicit cast required
   begin
      Put_Line ("Converted: " & P2'Image);
   end;

   -- Enumeration iteration
   for Each_Day in Day loop
      Put (Each_Day'Image & " ");
   end loop;
   New_Line;

end Types;
