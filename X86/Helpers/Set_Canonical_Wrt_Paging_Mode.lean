-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Set_Canonical_Wrt_Paging_Mode)
import X86.Runtime
import X86.Helpers.Std.Bits.All_Ones
import X86.Helpers.Std.Bits.Zero
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Set_Canonical_Wrt_Paging_Mode
    (address : Bits 64) :
    Runtime.SpecM Exception (State σ) (Bits 64) := do
  Runtime.assert ((← CR0.PG) == 0b1 and (← CR4.PAE) == 0b1 and (← get).IA32_EFER.LME == 0b1)
  let position : Int ← do
    if (← CR4.LA57) == 0b1 then
      pure 57
    else
      pure 48

  return (← (do if (← require address[position - 1 +: 1]) == 0b0 then pure (BitVec.cast (by omega) (concatBits (leftSize := ((64 : Int) - position)) (rightSize := position) (← Std.Bits.Zero (64 - position)) (← require address[0 +: position])) : Bits 64) else pure (BitVec.cast (by omega) (concatBits (leftSize := ((64 : Int) - position)) (rightSize := position) (← Std.Bits.All_Ones (64 - position)) (← require address[0 +: position])) : Bits 64)))

end X86.Helpers
