-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Write_YMM)
import X86.Runtime
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.Std.Bits.Zero
import X86.Helpers.YMM
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Write_YMM (rrrrr : Bits 5) (value : Bits 256) : Runtime.SpecM Exception (State σ) Unit := do
  let index : Bits 5 ← do
    if (← In_64Bit_Mode) then
      pure rrrrr
    else
      pure (concatBits (leftSize := 2) (rightSize := 3) (0b00 : Bits 2) rrrrr[2:0])

  YMM_write (Unsigned index) value

  if (concatBits (leftSize := 1) (rightSize := 1) (← XCR0.ZMM_Hi256) (← XCR0.Hi16_ZMM) == (0b11 : Bits 2)) then
    let __check83 : Int := Unsigned index
    Runtime.assert (__check83 < 32)
    Runtime.assert (0 ≤ __check83)
    ZMM.set __check83 (assignSlice (← ZMM.get __check83) 256 256 (← Std.Bits.Zero 256))

end X86.Helpers
