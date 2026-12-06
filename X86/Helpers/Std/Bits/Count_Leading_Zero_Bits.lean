-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Count_Leading_Zero_Bits {size : Int}
    (x : Bits size) :
    Except (Runtime.Error Empty) (Int) := do
  Runtime.assert (0 ≤ size)

  for i in intRangeDown (size - 1) (0 : Int) do
    if ((← require x[i +: 1]) == 0b1) then
      return size - i - 1
  return size

end X86.Helpers
