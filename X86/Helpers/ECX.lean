-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=ECX)
import X86.Runtime
import X86.Helpers.Registers
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def ECX  : Runtime.SpecM Exception (State σ) (Bits 32) := do
  return Runtime.sliceInclusive (← RCX) 31 0

end X86.Helpers
