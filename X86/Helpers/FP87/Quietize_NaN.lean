-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.F80_Type
import X86.Helpers.FP87.Classify
import X86.Helpers.FP87_Class_Type
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

-- Intel SDM 325462-089US, Vol. 1, Section 4.8.3.5: quieting sets the highest
-- fraction bit and preserves the other bits. XML F80_Type and FP87::Classify
-- identify that bit as Mantissa[62]. QNaNs retain every bit; other classes are unsupported.
def FP87.Quietize_NaN (x : F80_Type) : Except (Runtime.Error Empty) (F80_Type) := do
  Runtime.assert (← (do
    let __check85 : FP87_Class_Type ← FP87.Classify x
    pure ((__check85 == FP87_Class_Type.FP87_Class_SNaN) || (__check85 == FP87_Class_Type.FP87_Class_QNaN))))
  let quiet_bit : Bits 64 := concatBits (leftSize := 2) (rightSize := 62) (0b01 : Bits 2) (← Std.Bits.Zero 62)
  let mut result : F80_Type := x
  result := F80_Type.setMantissa result ((BitVec.cast (by omega) (F80_Type.Mantissa x) : Bits 64) or quiet_bit)
  return result

end X86.Helpers
