-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Integer.Is_Even (x : Int) : Except (Runtime.Error Empty) (Bool) := do
  return x[0 +: 1] == 0b0

end X86.Helpers
