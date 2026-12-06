-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Get_Breakpoint_Properties)
import X86.Runtime
import X86.Helpers.Std.Unreachable
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

def Get_Breakpoint_Properties
    (bp_index : Int) :
    Runtime.SpecM Exception (State σ) (Bool × Bits 2 × Bits 64 × Bits 2) := do
  Runtime.assert (bp_index in {0..3})

  match bp_index with
  | 0 => do
    return ((← DR7.L0) == 0b1 or (← DR7.G0) == 0b1, (← DR7.RW0), (← get).DR0, (← DR7.LEN0))
  | 1 => do
    return ((← DR7.L1) == 0b1 or (← DR7.G1) == 0b1, (← DR7.RW1), (← get).DR1, (← DR7.LEN1))
  | 2 => do
    return ((← DR7.L2) == 0b1 or (← DR7.G2) == 0b1, (← DR7.RW2), (← get).DR2, (← DR7.LEN2))
  | 3 => do
    return ((← DR7.L3) == 0b1 or (← DR7.G3) == 0b1, (← DR7.RW3), (← get).DR3, (← DR7.LEN3))
  | _ => do
    Std.Unreachable

end X86.Helpers
