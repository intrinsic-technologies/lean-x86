-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP%3A%3APrioritize_Operand_Exceptions)
import X86.Runtime
import X86.Helpers.FP_Exception_Flags_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP.Prioritize_Operand_Exceptions
    (exceptions : FP_Exception_Flags_Type) (mask : Bits 6) :
    Except (Runtime.Error Empty) (FP_Exception_Flags_Type) := do
  let unmasked_exceptions : FP_Exception_Flags_Type := exceptions and ~~~ mask
  if (FP_Exception_Flags_Type.IE exceptions == 0b1) then
    return 0b000001
  else
    if (FP_Exception_Flags_Type.ZE exceptions == 0b1) then
      return 0b000100
    else
      if (FP_Exception_Flags_Type.DE unmasked_exceptions == 0b1) then
        return 0b000010
      else
        return exceptions

end X86.Helpers
