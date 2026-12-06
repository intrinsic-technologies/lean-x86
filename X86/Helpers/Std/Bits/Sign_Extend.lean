-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Sign_Extend {exception : Type} {m : Type → Type}
    [Monad m] [MonadExcept (Runtime.Error exception) m] {source_size : Int}
    (x : Bits source_size) (target_size : Int) : m (Bits target_size) := do
  Runtime.Sign_Extend x target_size

end X86.Helpers
