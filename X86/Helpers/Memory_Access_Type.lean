-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Memory_Access_Type)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

inductive Memory_Access_Type where
  | Memory_Read
  | Memory_Write
  | Memory_Read_Modify_Write
  | Memory_Execute
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
