import Prelude.Bindings.Contract
import X86.Helpers.Get_Repeat_String_Stride

set_option autoImplicit false

namespace Prelude.Bindings.StringStride

open X86

open Prelude.Bindings.Contract

open X86.Helpers

structure Input where
  operandSize : Int
  count : Int
  deriving DecidableEq, Repr

/-- Repeated MOVS, STOS, LODS, INS, OUTS and SCAS pass a positive count from a
register of at most 64 bits. By convention the caller chooses a stride from one
to the remaining count. INS and OUTS check permission once per stride. SCAS can
stop earlier on its flag condition. CMPS compares one pair per step without
calling this binding.

Fast MOVS and STOS can report a data breakpoint at the end of a stride. INS and
OUTS report a breakpoint on the buffer after the element that hit it and a port
breakpoint after the first element. A caller must end a step at such a trap and
choose one for ordinary single-stepping (TF set, BTF clear). See SDM 093 Vol. 1
§§7.3.9.2–3, Vol. 2B REP/REPE/REPNE and Vol. 3B §§20.3.1.2 and 20.3.1.4. -/
def contract (σ : Type) :
    Contract (X86.State σ) Input Int :=
  Contract.mk
    (fun _ input =>
      (input.operandSize = 8 ∨ input.operandSize = 16 ∨ input.operandSize = 32 ∨ input.operandSize = 64) ∧
        0 < input.count ∧ input.count < 2 ^ 64)
    (fun _ input stride => 0 < stride ∧ stride ≤ input.count)

def Satisfies {σ : Type}
    (implementation : Get_Repeat_String_Stride.Binding σ) : Prop :=
  (contract σ).Satisfies (m := Id)
    (fun input => implementation.call input.operandSize input.count)

end Prelude.Bindings.StringStride
