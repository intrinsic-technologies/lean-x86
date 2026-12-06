-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP%3A%3AArithmetic_Op_Type)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

inductive «FP::Arithmetic_Op_Type» where
  | FP_ADD
  | FP_SUB
  | FP_MUL
  | FP_DIV
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
