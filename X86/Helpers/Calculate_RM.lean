-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Calculate_RM)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Calculate_RM
    (mod : Bits 2) (rm : Bits 3) (context : Instruction_Context) :
    Except (Runtime.Error Empty) (Bits 5) := do
  let sib_encoding : Bool := mod != 0b11 and rm == 0b100
  let mut retval : Bits 5 := concatBits (leftSize := 2) (rightSize := 3) (0b00 : Bits 2) rm

  if (not sib_encoding) then
    retval := (assignSlice retval 3 1 context.rex_b3)

    retval := (assignSlice retval 4 1 (if mod == 0b11 and context.evex_prefix_present then context.rex_x3 else context.rex_b4))

  return retval

end X86.Helpers
