-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=INTR_PERMISSION_BASE_OFFSET)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def INTR_PERMISSION_BASE_OFFSET : Bits 64 := (102 : Bits 64)

end X86.Helpers
