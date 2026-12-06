-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3AQNaN_Indefinite)
import X86.Runtime
import X86.Helpers.F80_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def FP87.QNaN_Indefinite  : Except (Runtime.Error Empty) (F80_Type) := do
  let qnan_indefinite : F80_Type := concatBits (leftSize := 1) (rightSize := 79) (0b1 : Runtime.Bit) (concatBits (leftSize := 15) (rightSize := 64) (0x7FFF : Bits 16)[0 +: 15] (0xC000000000000000 : Bits 64))
  return qnan_indefinite

end X86.Helpers
