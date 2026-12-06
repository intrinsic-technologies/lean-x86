-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Integer.Max (left right : Int) : Int :=
  if decide (left ≥ right) then left else right

end X86.Helpers
