-- Ada 2022 Lesson 01: Syntax Basics
-- Compile: gnatmake 01_hello.adb && ./01_hello
--
-- Ada is verbose by design. Every keyword has a reason.
-- "with" = import package. "use" = bring names into scope (like Rust's "use X::*").

with Ada.Text_IO;         -- standard I/O package
with Ada.Integer_Text_IO; -- integer formatting
use  Ada.Text_IO;

procedure Hello is
   -- Variables declared in a declarative region, BEFORE "begin"
   -- Type comes AFTER the name, like Rust ("name : Type")
   Name    : constant String  := "Will";
   Counter : Integer          := 0;
   Pi      : constant Float   := 3.14159;
begin
   -- Put_Line = println!
   Put_Line ("Hello, " & Name & "!");  -- & is string concatenation

   -- Loops: Ada has three loop forms
   -- 1. Simple loop (infinite, break with "exit")
   loop
      Counter := Counter + 1;          -- no ++ operator in Ada
      exit when Counter = 3;           -- "exit when" = "break if"
   end loop;

   Put_Line ("Counter: " & Counter'Image);  -- 'Image = .to_string() for any type

   -- 2. For loop (inclusive on both ends — unlike Rust's 0..n)
   for I in 1 .. 5 loop
      Ada.Integer_Text_IO.Put (I, Width => 3);
   end loop;
   New_Line;

   -- 3. While loop
   declare
      X : Integer := 10;
   begin
      while X > 0 loop
         X := X - 3;
      end loop;
      Put_Line ("X ended at: " & X'Image);  -- will be negative: Ada doesn't underflow here
   end;

   -- If/elsif/else (note: "elsif" not "else if")
   if Counter > 5 then
      Put_Line ("big");
   elsif Counter > 2 then
      Put_Line ("medium");    -- this branch fires
   else
      Put_Line ("small");
   end if;

   -- Case statement (must be exhaustive, like Rust match)
   case Counter is
      when 1      => Put_Line ("one");
      when 2      => Put_Line ("two");
      when 3      => Put_Line ("three");  -- fires
      when others => Put_Line ("many");   -- "others" = Rust's _
   end case;

   Put_Line ("Pi is approximately" & Pi'Image);
end Hello;
