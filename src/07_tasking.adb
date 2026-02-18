-- Ada 2022 Lesson 07: Tasking
-- Ada's concurrency is part of the LANGUAGE STANDARD, not a library.
-- Two primitives: Tasks (threads) and Protected Objects (Mutex + data, built-in).
--
-- This is what Arc<Mutex<T>> + thread::spawn looks like without the ceremony.

with Ada.Text_IO;    use Ada.Text_IO;
with Ada.Calendar;   use Ada.Calendar;

procedure Tasking is

   -- PROTECTED OBJECT = data + its lock, inseparable.
   -- No way to access the data without going through the protection.
   -- Entries, functions, and procedures have different access rules:
   --   function   → concurrent read access (no mutation)
   --   procedure  → exclusive write access
   --   entry      → exclusive access + can block on a condition

   protected Counter is
      procedure Increment;
      procedure Decrement;
      function  Value return Integer;
      entry     Wait_For_Zero;  -- blocks until condition is true
   private
      Count : Integer := 0;
   end Counter;

   protected body Counter is
      procedure Increment is begin Count := Count + 1; end Increment;
      procedure Decrement is begin Count := Count - 1; end Decrement;
      function  Value return Integer is (Count);

      -- "when" guard — entry only accepts a call when this is true
      entry Wait_For_Zero when Count = 0 is
      begin
         null;  -- nothing to do; the guard already ensured Count = 0
      end Wait_For_Zero;
   end Counter;

   -- TASK = a concurrent thread of execution.
   -- Declared like a type or as a single object.

   task type Worker is
      entry Start (ID : Integer);  -- synchronization point: rendezvous
   end Worker;

   task body Worker is
      My_ID : Integer;
   begin
      -- Wait for the main task to call Start — this is rendezvous
      accept Start (ID : Integer) do
         My_ID := ID;
      end Start;

      -- Do some work
      for I in 1 .. 5 loop
         Counter.Increment;
         Put_Line ("Worker" & My_ID'Image & " incremented → "
                   & Counter.Value'Image);
         delay 0.01;  -- yield for 10ms
      end loop;

      for I in 1 .. 5 loop
         Counter.Decrement;
      end loop;

      Put_Line ("Worker" & My_ID'Image & " done.");
   end Worker;

   -- Instantiate two workers
   W1, W2 : Worker;

begin
   Put_Line ("Main: starting workers.");

   -- Rendezvous: main task calls entry, worker task accepts it.
   -- Both sides block until the other arrives — like a channel send/recv.
   W1.Start (1);
   W2.Start (2);

   Put_Line ("Main: workers started, waiting for counter to reach zero.");

   -- Block here until Counter hits 0
   Counter.Wait_For_Zero;

   Put_Line ("Main: counter is zero. Final value: " & Counter.Value'Image);

   -- Tasks complete and are joined automatically when they go out of scope.
   -- No explicit join needed (unlike Rust's JoinHandle).

end Tasking;
