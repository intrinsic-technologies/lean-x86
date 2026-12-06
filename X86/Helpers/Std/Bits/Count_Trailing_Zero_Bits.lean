-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Count_Trailing_Zero_Bits {size : Int}
    (x : Bits size) :
    Except (Runtime.Error Empty) (Int) := do
  Runtime.assert (0 ≤ size)

  for i in intRange (0 : Int) (size - 1) do
    if ((← require x[i +: 1]) == 0b1) then
      return i
  return size

end X86.Helpers
