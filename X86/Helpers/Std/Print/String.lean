-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def Std.Print.String (x : String) : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.print x

end X86.Helpers
