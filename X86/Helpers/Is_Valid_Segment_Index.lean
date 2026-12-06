-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_Valid_Segment_Index)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def Is_Valid_Segment_Index
    (index : Bits 3) (is_write : Bool) :
    Except (Runtime.Error Empty) (Bool) := do
  return if is_write then ((index == (0b000 : Bits 3)) || (index == (0b010 : Bits 3)) || (index == (0b011 : Bits 3)) || (index == (0b100 : Bits 3)) || (index == (0b101 : Bits 3))) else ((index == (0b000 : Bits 3)) || (index == (0b001 : Bits 3)) || (index == (0b010 : Bits 3)) || (index == (0b011 : Bits 3)) || (index == (0b100 : Bits 3)) || (index == (0b101 : Bits 3)))

end X86.Helpers
