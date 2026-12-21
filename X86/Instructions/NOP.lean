-- Generated; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=NOP)
import X86.Runtime
import X86.Cpuid
import X86.Helpers.Effective_Address
import X86.Helpers.FP87.Is_Enabled
import X86.Helpers.Fetch_Operand_Bytes
import X86.Helpers.Instruction_Context
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Report_Not_Available_Exception
import X86.Helpers.Segment
import X86.Helpers.Unimplemented_Feature
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]
  [X86.Helpers.Translate_Linear_To_Physical.Semantics σ]
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.__Physical_Mem_Fetch.Binding σ]
  [X86.__Trace_Physical_Mem.Binding σ]
  [X86.Config.Value.Feature_4G_Limit_Treated_As_Flat_Segment]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]
  [X86.Accelerate (X86.Helpers.Mem_Fetch.source (σ := σ))]

-- XML has no NOP body. This local body implements the SDM's architectural no-op;
-- instruction bytes are fetched, but the apparent memory operand is not read.
-- https://intel.github.io/SDM/sdm.html?instr=NOP
def Instructions.Operations.NOP  : Except (Runtime.Error Empty) Unit := do
  pure ()

def Instructions.NOP_90
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F1F
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_Address_End
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) (Bits 64) := do
  if (context.address_size == 16) then
    let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
    return next_ip
  return (← Fetch_Address_Bytes ip mod rm)

def Instructions.NOP_MEMv_0F1F
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r3
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r4
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r5
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r6
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_0F18r7
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F19
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F19
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F1A
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F1A
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F1B
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F1B
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F1C
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F1C
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F1D
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F1D
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_GPRv_0F1E
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_GPRv_GPRv_0F1E
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_0F18r4
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_0F18r5
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_0F18r6
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.NOP_MEMv_0F18r7
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let (_, _, next_ip, _, _) ← Effective_Address context.address_size context mod rm 1 ip
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.Obsolete_X87_NOP
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  if (not (← FP87.Is_Enabled)) then
    liftM (Report_Not_Available_Exception)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.FENI8087_NOP
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  Instructions.Obsolete_X87_NOP ip context

def Instructions.FDISI8087_NOP
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  Instructions.Obsolete_X87_NOP ip context

def Instructions.FSETPM287_NOP
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  Instructions.Obsolete_X87_NOP ip context

def Instructions.NOP_GPRv_GPRv_0F0D
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := ip })
  Instructions.Operations.NOP

def Instructions.PREFETCH_EXCLUSIVE_MEMmprefetch
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

-- Where CPUID reports PREFETCHWT1 (CPUID.(EAX=07H,ECX=0):ECX[0]), XED's Knights
-- Landing table (datafiles/knl/knl-isa.xed.txt) decodes these bytes as
-- PREFETCHWT1, which the model does not implement; LOCK is #UD for both
-- (Intel SDM PREFETCHWT1).
def Instructions.PREFETCH_RESERVED_0F0Dr2
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  if (← CPUID_Bit 0x00000007 0x00000000 0b10 0b00000) then
    Unimplemented_Feature "unselected PREFETCHWT1 instruction form" false true
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.PREFETCH_RESERVED_0F0Dr4
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.PREFETCH_RESERVED_0F0Dr5
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.PREFETCH_RESERVED_0F0Dr6
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

def Instructions.PREFETCH_RESERVED_0F0Dr7
    (ip : Bits 64) (context : Instruction_Context) (mod : Bits 2) (rm : Bits 3) :
    Runtime.SpecM Exception (State σ) Unit := do
  let next_ip : Bits 64 ← Instructions.NOP_Address_End ip context mod rm
  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)
  modify ({ · with Next_IP := next_ip })
  Instructions.Operations.NOP

end X86
