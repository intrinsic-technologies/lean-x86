-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Integer.Power2 {exception : Type} {m : Type → Type}
    [Monad m] [MonadExcept (Runtime.Error exception) m]
    (x : Int) : m (Int) := do
  Runtime.Power2 x

end X86.Helpers
