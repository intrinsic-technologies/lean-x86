-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Bits.From_Integer
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Multiply_int {n : Int}
    (left : Bits n) (right : Int) :
    Except (Runtime.Error Empty) (Bits n) := do
  Runtime.assert (0 ≤ n)

  return left * (← Std.Bits.From_Integer right n)

end X86.Helpers
