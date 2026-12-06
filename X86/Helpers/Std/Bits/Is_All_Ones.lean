-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Bits.All_Ones
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Is_All_Ones {size : Int} (x : Bits size) : Except (Runtime.Error Empty) (Bool) := do
  Runtime.assert (0 ≤ size)

  return x == (← Std.Bits.All_Ones size)

end X86.Helpers
