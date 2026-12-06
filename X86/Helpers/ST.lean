-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=ST)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.FP87.Get_Tag_Word_Value
import X86.Helpers.FP87_Status_Type
import X86.Helpers.Std.Bits.Add_int
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def ST (i : Int) : Runtime.SpecM Exception (State σ) (F80_Type) := do
  Runtime.assert (i < 8)
  let index : Bits 3 ← Std.Bits.Add_int (n := 3) (← FP87_Status.TOP) i
  let tag : Bits 2 := Runtime.sliceElement (← get).FP87_Tag_Word 2 (Unsigned index)
  if (tag == 0b11) then
    FP87_Status.setSF 0b1
  return (← FP87.get (Unsigned index))

def ST_write (i : Int) (value : F80_Type) : Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (i < 8)
  let index : Bits 3 ← Std.Bits.Add_int (n := 3) (← FP87_Status.TOP) i
  let value_1 ← FP87.Get_Tag_Word_Value value
  let original := (← get).FP87_Tag_Word
  let updated := assignSlice original ((Unsigned index) * (2 : Int)) 2 value_1
  modify ({ · with FP87_Tag_Word := updated })
  FP87.set (Unsigned index) value

end X86.Helpers
