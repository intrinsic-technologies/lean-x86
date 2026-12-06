-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Integer.Abs (x : Int) : Except (Runtime.Error Empty) (Int) := do
  return if decide (x ≥ 0) then x else - x

end X86.Helpers
