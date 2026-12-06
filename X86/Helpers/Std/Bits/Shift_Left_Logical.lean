-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Bits.Shift_Left_Logical_Restricted
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Shift_Left_Logical {size : Int}
    (x : Bits size) (amount : Int) :
    Except (Runtime.Error Empty) (Bits size) := do
  Runtime.assert (0 ≤ size)
  Runtime.assert (0 ≤ amount)

  if (decide (amount < size)) then
    return (← Std.Bits.Shift_Left_Logical_Restricted (size := size) x amount)
  else
    return (← Std.Bits.Zero size)

end X86.Helpers
