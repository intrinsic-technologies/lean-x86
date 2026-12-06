-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Random_Value)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

structure Random_Value where
  Ready : Bool
  Data : Bits 384
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
