-- Generated; do not edit.
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

inductive Rounding_Mode where
  | Rounding_Mode_RNE
  | Rounding_Mode_RTN
  | Rounding_Mode_RTP
  | Rounding_Mode_RTZ
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
