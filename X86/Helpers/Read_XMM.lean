-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Read_XMM)
import X86.Runtime
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.XMM
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Read_XMM (rrrrr : Bits 5) (size : Int) : Runtime.SpecM Exception (State σ) (Bits size) := do
  Runtime.assert (0 ≤ size)

  let index : Bits 5 ← do
    if (← In_64Bit_Mode) then
      pure rrrrr
    else
      pure (concatBits (leftSize := 2) (rightSize := 3) (0b00 : Bits 2) rrrrr[2:0])
  Runtime.assert (size ≤ 128)
  return Runtime.BitSlice.get (← XMM (Unsigned index)) 0 size

end X86.Helpers
