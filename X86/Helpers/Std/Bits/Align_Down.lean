-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Align_Down {size : Int}
    (x : Bits size) (y : Int) :
    Except (Runtime.Error Empty) (Bits size) := do
  Runtime.assert (0 ≤ size)

  Runtime.assert (decide (Nat.isPowerOfTwo (Int.toNat y)))
  return x and ~~~ (y - 1)[0 +: size]

end X86.Helpers
