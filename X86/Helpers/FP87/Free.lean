-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3AFree)
import X86.Runtime
import X86.Helpers.FP87_Status_Type
import X86.Helpers.Std.Bits.Add_int
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def FP87.Free (i : Int) : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (i in {0..7})

  let index : Bits 3 ← Std.Bits.Add_int (n := 3) (← FP87_Status.TOP) i
  let original := (← get).FP87_Tag_Word
  let updated := assignSlice original ((Unsigned index) * (2 : Int)) 2 (0b11 : Bits 2)
  modify ({ · with FP87_Tag_Word := updated })

end X86.Helpers
