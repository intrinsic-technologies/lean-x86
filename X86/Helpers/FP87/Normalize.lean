-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3ANormalize)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.Std.Bits.Is_Zero
import X86.Helpers.Std.Bits.Shift_Left_Logical
import X86.Helpers.Std.Bits.Zero_Extend
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP87.Normalize (x : F80_Type) : Except (Runtime.Error Empty) (F80_Type) := do
  let mut result : F80_Type := x

  for _ in _root_.X86.Runtime.intRange 1 64 do
    if (F80_Type.Mantissa result)[63 +: 1] == 0b0 and not (← Std.Bits.Is_Zero (size := 64) (F80_Type.Mantissa result)) then
      result := F80_Type.setMantissa result (← Std.Bits.Shift_Left_Logical (size := 64) (F80_Type.Mantissa result) 1)
      result := F80_Type.setExponent result ((BitVec.cast (by omega) (F80_Type.Exponent result) : Bits 15) - (← Std.Bits.Zero_Extend (source_size := 4) 0b0001 15))
    else
      break

  return result

end X86.Helpers
