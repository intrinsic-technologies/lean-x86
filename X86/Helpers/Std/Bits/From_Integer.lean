-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.From_Integer {exception : Type} {m : Type → Type}
    [Monad m] [MonadExcept (Runtime.Error exception) m]
    (x size : Int) : m (Bits size) := do
  Runtime.From_Integer x size

end X86.Helpers
