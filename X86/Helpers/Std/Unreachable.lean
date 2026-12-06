-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.End_Execution
import X86.Helpers.Std.Print.String
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Std.Unreachable {α : Type} : Runtime.SpecM Exception (State σ) α := do
  Std.Print.String "Unreachable() function called.\n"
  Std.Print.String "This should be impossible - report a bug in the specification\n"
  Std.End_Execution false

end X86.Helpers
