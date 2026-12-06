-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Bits.All_Ones
import X86.Helpers.Std.Bits.Shift_Right_Arithmetic_Restricted
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Bits.Shift_Right_Arithmetic {size : Int}
    (x : Bits size) (amount : Int) :
    Except (Runtime.Error Empty) (Bits size) := do
  Runtime.assert (0 ≤ size)

  if (decide (amount < size)) then
    return (← Std.Bits.Shift_Right_Arithmetic_Restricted (size := size) x amount)
  else
    if ((← require x[size - 1 +: 1]) == 0b0) then
      return (← Std.Bits.Zero size)
    else
      return (← Std.Bits.All_Ones size)

end X86.Helpers
