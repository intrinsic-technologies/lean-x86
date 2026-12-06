-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3AGet_Tag_Word_Value)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.FP87.Classify
import X86.Helpers.FP87_Class_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP87.Get_Tag_Word_Value (value : F80_Type) : Except (Runtime.Error Empty) (Bits 2) := do
  match (← FP87.Classify value) with
  | FP87_Class_Type.FP87_Class_Normal => do
    return 0b00
  | FP87_Class_Type.FP87_Class_Zero => do
    return 0b01
  | _ => do
    return 0b10

end X86.Helpers
