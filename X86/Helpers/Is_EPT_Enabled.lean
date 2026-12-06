-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Is_EPT_Enabled)
import X86.Runtime
import X86.Helpers.VMX_Operation_Type
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.VM_Exec_Controls2.Binding σ]

def Is_EPT_Enabled  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← get).VMX_Operation_Mode == VMX_Operation_Type.VMX_Non_Root and (← VM_Exec_Controls2).Enable_EPT == 0b1

end X86.Helpers
