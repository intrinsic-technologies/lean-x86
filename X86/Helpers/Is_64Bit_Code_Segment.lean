-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_64Bit_Code_Segment)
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

variable {σ : Type}

def Is_64Bit_Code_Segment.source
    (segment : Segment) :
    Runtime.SpecM Exception (State σ) (Bool) := do
  return (← get).IA32_EFER.LMA == 0b1 and (← Is_Code_Segment segment) and (← Segment_Descriptor.L.partial segment.descriptor) == 0b1 and (← Segment_Descriptor.D.partial segment.descriptor) == 0b0

def Is_64Bit_Code_Segment [X86.Accelerate (Is_64Bit_Code_Segment.source (σ := σ))]
    (segment : Segment) :
    Runtime.SpecM Exception (State σ) (Bool) := do
  accelerated Is_64Bit_Code_Segment.source segment

end X86.Helpers
