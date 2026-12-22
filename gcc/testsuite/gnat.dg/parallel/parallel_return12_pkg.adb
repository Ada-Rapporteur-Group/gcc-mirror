-- { dg-options "-gnat2022" }

with LWT.Parallelism; use LWT.Parallelism;
with parallel_return12_pkg;

package body parallel_return12_pkg is
   function run_test (A : Ret_Type; B : Ret_Type; C : Boolean)
     return Ret_Type
   is
   begin
      parallel for I in 1 .. 100 loop
         if C then
            begin
               return A;
            end;
         else
            return B;
         end if;
      end loop;
      return B;
   end run_test;
end parallel_return12_pkg;
