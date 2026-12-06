-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3ACalculate_Abridged_Tag_Word)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

variable {σ : Type}

def FP87.Calculate_Abridged_Tag_Word  : Runtime.SpecM Exception (State σ) (Bits 8) := do
  let mut ftw8 : Runtime.InitializedBits 8 := Runtime.InitializedBits.empty 8

  for i in intRange (0 : Int) (7 : Int) do
    ftw8 := Runtime.InitializedBits.writeSlice ftw8 i 1 (if Runtime.sliceElement (← get).FP87_Tag_Word 2 i == 0b11 then (0b0 : Runtime.Bit) else (0b1 : Runtime.Bit))

  return (← Runtime.InitializedBits.read ftw8)

end X86.Helpers
