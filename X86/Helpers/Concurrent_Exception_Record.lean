-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Concurrent_Exception_Record)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

structure Concurrent_Exception_Record where
  vector : Int
  valid : Bool
  deriving Repr, DecidableEq, Inhabited

end X86.Helpers
