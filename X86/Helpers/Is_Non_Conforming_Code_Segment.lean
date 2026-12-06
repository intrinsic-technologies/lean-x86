-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_Non_Conforming_Code_Segment)
import X86.Runtime
import X86.Helpers.Is_Code_Segment
import X86.Helpers.Segment
import X86.Helpers.Segment_Descriptor
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Is_Non_Conforming_Code_Segment (segment : Segment) : Except (Runtime.Error Empty) (Bool) := do
  return (← Is_Code_Segment segment) and (← Segment_Descriptor.Conforming.partial segment.descriptor) == 0b0

end X86.Helpers
