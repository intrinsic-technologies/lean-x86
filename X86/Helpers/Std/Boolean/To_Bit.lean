-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Boolean.To_Bit (x : Bool) : Except (Runtime.Error Empty) (Runtime.Bit) := do
  return if x then 0b1 else 0b0

end X86.Helpers
