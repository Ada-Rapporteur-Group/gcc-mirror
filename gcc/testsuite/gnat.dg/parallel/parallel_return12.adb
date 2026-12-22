-- { dg-do run }
-- { dg-options "-gnat2022" }

with LWT.Parallelism; use LWT.Parallelism;
with parallel_return12_pkg;
with controlled_type_test_obj;

with Ada.Text_IO; use Ada.Text_IO;

procedure parallel_return12 is
   package CI_Pac is new controlled_type_test_obj
     (Object_Limit => 100);
   use CI_Pac;

   package P12_Int is new parallel_return12_pkg
     (Ret_Type => Integer);
   package P12_Ctrl is new parallel_return12_pkg
     (Ret_Type => CI);

   A_Ctrl : CI;
   B_Ctrl : CI;

begin
   Set_Val (A_Ctrl, 2);
   Set_Val (B_Ctrl, 3);

   if P12_Int.run_test (1, 4, True) /= 1 then
      raise Program_Error;
   end if;

   declare
      C_Ctrl : CI := P12_Ctrl.run_test
        (A_Ctrl, B_Ctrl, False);
   begin
      if Get_Val (C_Ctrl) /= 3 or else Get_C_Id (C_Ctrl) /= 2 then
         raise Program_Error;
      end if;
   end;

end parallel_return12;
