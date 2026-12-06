-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Integer.Exp
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Signed_Saturate
    (x : Int) (size : Int) :
    Except (Runtime.Error Empty) (Bits size) := do
  Runtime.assert (1 ≤ size)

  let r : Int ← do
    if decide (x ≥ (← (2 : Int) ** (size - 1))) then
      pure ((← (2 : Int) ** (size - 1)) - 1)
    else
      if decide (x < - (← (2 : Int) ** (size - 1))) then
        pure (- (← (2 : Int) ** (size - 1)))
      else
        pure x
  return r[0 +: size]

end X86.Helpers
