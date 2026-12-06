-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_System_Segment)
import X86.Runtime
import X86.Helpers.Segment
import X86.Helpers.Segment_Descriptor
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Is_System_Segment (segment : Segment) : Except (Runtime.Error Empty) (Bool) := do
  return (← (do
    let operand := some ((← Segment_Descriptor.S.partial segment.descriptor) == 0b0)
    let operand_1 := segment.descriptor_valid
    let value ← Runtime.readInitialized operand
    let value_1 ← Runtime.readInitialized operand_1
    pure (value and value_1)))

end X86.Helpers
