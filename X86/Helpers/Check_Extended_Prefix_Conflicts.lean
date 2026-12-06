-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Check_Extended_Prefix_Conflicts)
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Check_Extended_Prefix_Conflicts (context : Instruction_Context) : Result Unit := do
  if (context.lock_prefix_present or context.rex_prefix_present or context.osz_prefix_present or context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  return ()

end X86.Helpers
