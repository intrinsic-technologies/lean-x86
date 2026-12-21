-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Instruction_Context
import X86.Helpers.Mem_Fetch
import X86.Helpers.Std.Bits.Add_int
import X86.Helpers.Std.Integer.Positive_Divide
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]
  [X86.Helpers.Translate_Linear_To_Physical.Semantics σ]
  [X86.__Physical_Mem_Fetch.Binding σ]
  [X86.__Trace_Physical_Mem.Binding σ]
  [X86.Config.Value.Feature_4G_Limit_Treated_As_Flat_Segment]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]
  [X86.Accelerate (X86.Helpers.Mem_Fetch.source (σ := σ))]

def Fetch_Bytes (ip : Bits 64) (count : Int) : Runtime.SpecM Exception (State σ) Unit := do
  for index in intRange (0 : Int) (count - 1) do
    let _ ← Mem_Fetch (← Std.Bits.Add_int (n := 64) ip index) 8

def Fetch_Immediate (ip : Bits 64) (size : Int) : Runtime.SpecM Exception (State σ) Unit := do
  Fetch_Bytes ip (← Std.Integer.Positive_Divide size 8)

def Fetch_Address_Bytes
    (ip : Bits 64) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) (Bits 64) := do
  let mut displacement : Int := if mod == 0b01 then 1 else if mod == 0b10 or rm == 0b101 then 4 else 0
  let mut next_ip : Bits 64 := ip
  if (rm == 0b100) then
    let sib : Bits 8 ← Mem_Fetch ip 8
    next_ip := (← Std.Bits.Add_int (n := 64) ip 1)
    if (mod == 0b00 and sib[2:0] == 0b101) then
      displacement := 4
  Fetch_Bytes next_ip displacement
  return (← Std.Bits.Add_int (n := 64) next_ip displacement)

def Fetch_Address_Tail
    (ip : Bits 64) (modrm : Bits 8) :
    Runtime.SpecM Exception (State σ) (Bits 64) := do
  return (← Fetch_Address_Bytes ip modrm[7:6] modrm[2:0])

def Fetch_After_ModRM
    (ip : Bits 64) (_context : Instruction_Context) (modrm : Bits 8) (immediate_size : Int) :
    Runtime.SpecM Exception (State σ) Unit := do
  if (modrm[7:6] == 0b11) then
    Fetch_Immediate ip immediate_size
  else
    Fetch_Immediate (← Fetch_Address_Tail ip modrm) immediate_size

def Fetch_Operand_Bytes
    (ip : Bits 64) (context : Instruction_Context) (immediate_size : Int) :
    Runtime.SpecM Exception (State σ) Unit := do
  let modrm : Bits 8 ← Mem_Fetch ip 8
  Fetch_After_ModRM (← Std.Bits.Add_int (n := 64) ip 1) context modrm immediate_size

end X86.Helpers
