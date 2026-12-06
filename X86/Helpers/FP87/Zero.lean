-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3AZero)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP87.Zero (sign : Runtime.Bit) : Except (Runtime.Error Empty) (F80_Type) := do
  let mut zero : F80_Type ← Std.Bits.Zero 80
  zero := F80_Type.setSign zero sign
  return zero

end X86.Helpers
