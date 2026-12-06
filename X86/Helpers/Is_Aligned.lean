-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_Aligned)
import X86.Runtime
import X86.Helpers.Std.Integer.Positive_Remainder
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Is_Aligned {n : Int} (x : Bits n) (size : Int) : Except (Runtime.Error Empty) (Bool) := do
  Runtime.assert (0 ≤ n)
  Runtime.assert (0 ≤ size)

  return (← Std.Integer.Positive_Remainder (Unsigned x) size) == 0

end X86.Helpers
