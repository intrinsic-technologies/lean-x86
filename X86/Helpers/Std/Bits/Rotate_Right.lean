-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Integer.Positive_Remainder
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Rotate_Right {size : Int}
    (x : Bits size) (amount : Int) :
    Except (Runtime.Error Empty) (Bits size) := do
  Runtime.assert (0 ≤ size)

  let distance : Int ← Std.Integer.Positive_Remainder amount size
  return (← (do Runtime.assert (distance + size ≤ size + size); Runtime.assert (0 ≤ distance); pure (← require (concatBits (leftSize := size) (rightSize := size) x x)[distance +: size])))

end X86.Helpers
