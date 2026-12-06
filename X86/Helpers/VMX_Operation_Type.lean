-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=VMX_Operation_Type)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

inductive VMX_Operation_Type where
  | Outside_VMX_Operation
  | VMX_Root
  | VMX_Non_Root
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
