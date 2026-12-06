-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Get_System_Segment_Size)
import X86.Runtime
import X86.Helpers.Segment
import X86.Helpers.Segment_Descriptor
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Get_System_Segment_Size (segment : Segment) : Runtime.SpecM Exception (State σ) (Int) := do
  Runtime.assert ((← Segment_Descriptor.S.partial segment.descriptor) == 0b0)

  if (Runtime.BitSlice.get (← Segment_Descriptor.«Type».partial segment.descriptor) 3 1 == 0b1) then
    if ((← get).IA32_EFER.LMA == 0b1) then
      return 64
    else
      return 32
  else
    return 16

end X86.Helpers
