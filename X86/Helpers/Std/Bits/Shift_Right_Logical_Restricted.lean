-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Shift_Right_Logical_Restricted {exception : Type} {m : Type → Type}
    [Monad m] [MonadExcept (Runtime.Error exception) m] {size : Int}
    (x : Bits size) (amount : Int) : m (Bits size) := do
  Runtime.shiftRightLogical x amount

end X86.Helpers
