-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Std.Bits.Repeat {exception : Type} {monad : Type → Type}
    [Monad monad] [MonadExcept (Runtime.Error exception) monad] {m : Int}
    (x : Bits m) (n : Int) : monad (Bits (m * n)) := do
  Runtime.repeatBits x n

end X86.Helpers
