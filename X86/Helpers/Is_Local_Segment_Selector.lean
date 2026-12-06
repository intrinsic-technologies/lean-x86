-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_Local_Segment_Selector)
import X86.Runtime
import X86.Helpers.Segment_Selector
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Is_Local_Segment_Selector
    (segment_selector : Segment_Selector) :
    Except (Runtime.Error Empty) (Bool) := do
  return Segment_Selector.TI segment_selector == 0b1

end X86.Helpers
