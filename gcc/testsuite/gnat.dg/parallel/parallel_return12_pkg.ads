generic
   type Ret_Type is private;
package parallel_return12_pkg is
   function run_test (A : Ret_Type; B : Ret_Type; C : Boolean)
     return Ret_Type;
end parallel_return12_pkg;
