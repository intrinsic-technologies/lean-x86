-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Set_Canonical_Wrt_Max_Size)
import X86.Runtime
import X86.Helpers.Std.Bits.All_Ones
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable
  [X86.Config.Value.Max_Linear_Address]

def Set_Canonical_Wrt_Max_Size (address : Bits 64) : Except (Runtime.Error Empty) (Bits 64) := do
  let position : Int ← Config.Read.Max_Linear_Address (exception := Empty)

  return (← (do if (← require address[position - 1 +: 1]) == 0b0 then pure (BitVec.cast (by omega) (concatBits (leftSize := ((64 : Int) - position)) (rightSize := position) (← Std.Bits.Zero (64 - position)) (← require address[0 +: position])) : Bits 64) else pure (BitVec.cast (by omega) (concatBits (leftSize := ((64 : Int) - position)) (rightSize := position) (← Std.Bits.All_Ones (64 - position)) (← require address[0 +: position])) : Bits 64)))

end X86.Helpers
