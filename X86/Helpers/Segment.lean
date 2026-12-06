-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Segment)
import X86.Runtime
import X86.Helpers.Descriptor_High
import X86.Helpers.Segment_Descriptor
import X86.Helpers.Segment_Selector

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

structure Segment where
  selector : Segment_Selector
  descriptor : Runtime.InitializedBits 64 := Runtime.InitializedBits.empty 64
  descriptor_high : Runtime.InitializedBits 64 := Runtime.InitializedBits.empty 64
  descriptor_valid : Option (Bool) := none
  is_stack : Option (Bool) := none
  is_code : Option (Bool) := none
  is_64bit_mode_data_segment : Option (Bool) := none
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
