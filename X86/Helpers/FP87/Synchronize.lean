-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP87%3A%3ASynchronize)
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def FP87.Synchronize  : Except (Runtime.Error Empty) Unit := do
  pure ()

end X86.Helpers
