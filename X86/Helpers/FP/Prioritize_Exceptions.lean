-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP%3A%3APrioritize_Exceptions)
import X86.Runtime
import X86.Helpers.FP_Exception_Flags_Type
import X86.Helpers.Std.Bits.Is_Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP.Prioritize_Exceptions
    (exceptions : FP_Exception_Flags_Type) (mask : Bits 6) :
    Except (Runtime.Error Empty) (FP_Exception_Flags_Type) := do
  let unmasked_pre_exceptions : Bool := not (← Std.Bits.Is_Zero (size := 3) (exceptions[2:0] and ~~~ mask[2:0]))

  return if unmasked_pre_exceptions then concatBits (leftSize := 3) (rightSize := 3) (0b000 : Bits 3) exceptions[2:0] else exceptions

end X86.Helpers
