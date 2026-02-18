-- Ada 2022 Lesson 03: Design by Contract
-- This is Ada's superpower. Pre/postconditions are part of the LANGUAGE,
-- not a library. SPARK can use them to PROVE correctness at compile time.
--
-- Compile with contracts enabled:
--   gnatmake -gnata 03_contracts.adb && ./03_contracts

with Ada.Text_IO; use Ada.Text_IO;

procedure Contracts is

   -- Subtype with predicate (richer than range — arbitrary boolean)
   subtype Even_Int is Integer
      with Dynamic_Predicate => Even_Int mod 2 = 0;

   subtype Positive_Odd is Integer
      with Dynamic_Predicate => Positive_Odd > 0 and Positive_Odd mod 2 /= 0;

   -- Function with Pre and Post conditions
   -- Pre  = caller's obligation (what must be true when called)
   -- Post = implementer's obligation (what must be true when returning)
   function Safe_Divide (Numerator, Denominator : Integer) return Integer
      with Pre  => Denominator /= 0,           -- caller must ensure this
           Post => (Numerator / Denominator) * Denominator
                  + (Numerator mod Denominator) = Numerator
   is
   begin
      return Numerator / Denominator;
   end Safe_Divide;

   -- The postcondition uses 'Result to refer to the return value
   function Square_Root_Approx (X : Float) return Float
      with Pre  => X >= 0.0,
           Post => abs (Square_Root_Approx'Result ** 2 - X) < 0.001
   is
      -- Newton's method
      Guess : Float := X / 2.0;
   begin
      for I in 1 .. 20 loop
         Guess := (Guess + X / Guess) / 2.0;
      end loop;
      return Guess;
   end Square_Root_Approx;

   -- Procedure with contract on in/out parameter
   procedure Double (X : in out Integer)
      with Pre  => X < Integer'Last / 2,  -- won't overflow
           Post => X = 2 * X'Old          -- 'Old captures pre-call value
   is
   begin
      X := X * 2;
   end Double;

   -- Type invariant — enforced at ALL entry/exit points of the package
   -- (works best in packages; here shown conceptually)
   type Bounded_Counter is record
      Value : Natural := 0;
      Max   : Positive := 100;
   end record
      with Dynamic_Predicate => Bounded_Counter.Value <= Bounded_Counter.Max;

   -- Variables
   E  : Even_Int := 4;
   N  : Integer  := 7;
   BC : Bounded_Counter := (Value => 50, Max => 100);

begin
   Put_Line ("Safe_Divide (10, 3): " & Safe_Divide (10, 3)'Image);
   Put_Line ("Sqrt (2.0): " & Square_Root_Approx (2.0)'Image);

   Double (N);
   Put_Line ("After Double (7): " & N'Image);  -- 14

   Put_Line ("Even: " & E'Image);
   Put_Line ("Bounded counter: " & BC.Value'Image);

   -- These would raise Assertion_Error if compiled with -gnata:
   -- N := Safe_Divide (10, 0);    -- Pre violated: Denominator = 0
   -- E := 3;                       -- Predicate violated: 3 is odd
   -- BC := (Value => 101, Max => 100);  -- Invariant violated

   Put_Line ("All contracts satisfied.");
end Contracts;
