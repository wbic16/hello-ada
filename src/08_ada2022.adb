-- Ada 2022 Lesson 08: What's New in Ada 2022
-- The most recent standard adds several quality-of-life features.

with Ada.Text_IO;            use Ada.Text_IO;
with Ada.Strings.Unbounded;  use Ada.Strings.Unbounded;

procedure Ada2022 is

   type Color is (Red, Green, Blue, Alpha);
   type Point is record X, Y : Float := 0.0; end record;

begin

   -- 1. 'Image now works on ANY type, including user-defined ones.
   --    In Ada 2012 this only worked on scalars. Now it's universal.
   declare
      C : Color := Green;
      P : Point := (X => 3.0, Y => 4.0);
   begin
      Put_Line (C'Image);     -- "GREEN"
      Put_Line (P'Image);     -- "(X => 3.0, Y => 4.0)"  ← automatic!
   end;

   -- 2. Target Name Symbol @ — refers to the left-hand side of an assignment.
   --    Eliminates the need to repeat a long name when updating a field.
   declare
      P : Point := (X => 1.0, Y => 2.0);
   begin
      P := @ with delta X => @ .X + 10.0;  -- @ = P on the right side
      Put_Line ("Updated X: " & P.X'Image);  -- 11.0
   end;

   -- 3. Delta Aggregates — update specific fields, keep the rest.
   --    Like Rust's struct update syntax: Point { x: 5.0, ..old }
   declare
      Origin : constant Point := (X => 0.0, Y => 0.0);
      P      : Point := (Origin with delta X => 5.0);  -- Y stays 0.0
   begin
      Put_Line ("Delta aggregate: " & P'Image);
   end;

   -- 4. Parallel constructs (Ada 2022)
   --    "parallel for" distributes iterations across worker threads.
   --    The runtime manages the thread pool — no manual spawn needed.
   declare
      Sum : Integer := 0;
   begin
      -- NOTE: requires GNAT with parallel support; may not work on all installs
      -- parallel for I in 1 .. 1_000_000 loop
      --    Sum := @ + I;  -- race condition without protection — use reduction
      -- end loop;
      --
      -- Safe parallel reduction (Ada 2022):
      -- parallel for I in 1 .. 1_000 reduce (Sum, "+") loop
      --    Sum := Sum + I;
      -- end loop;
      --
      -- Until GNAT support is confirmed, using sequential:
      for I in 1 .. 1_000 loop
         Sum := Sum + I;
      end loop;
      Put_Line ("Sum 1..1000: " & Sum'Image);  -- 500500
   end;

   -- 5. 'Reduce attribute — fold over an array
   declare
      type Int_Array is array (Positive range <>) of Integer;
      Data : constant Int_Array := (1, 2, 3, 4, 5, 6, 7, 8, 9, 10);
      Total : constant Integer :=
         Data'Reduce ("+", 0);       -- fold with "+" starting at 0
      Product : constant Integer :=
         Data'Reduce ("*", 1);       -- fold with "*" starting at 1
   begin
      Put_Line ("Reduce sum:     " & Total'Image);    -- 55
      Put_Line ("Reduce product: " & Product'Image);  -- 3628800
   end;

   -- 6. declare expressions (Ada 2022)
   --    Inline declarations in an expression context.
   declare
      Result : Integer :=
         (declare Temp : Integer := 42; begin Temp * Temp);
   begin
      Put_Line ("Declare expression: " & Result'Image);  -- 1764
   end;

   Put_Line ("Ada 2022 tour complete.");
end Ada2022;
