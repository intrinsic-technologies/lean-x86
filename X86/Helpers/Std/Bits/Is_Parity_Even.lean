-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Is_Parity_Even {size : Int}
    (x : Bits size) :
    Except (Runtime.Error Empty) (Bool) := do
  Runtime.assert (0 ≤ size)

  let mut r : Runtime.Bit := 0b0
  for i in intRange (0 : Int) (size - 1) do
    r := r xor (← require x[i +: 1])
  return r == 0b0

end X86.Helpers
