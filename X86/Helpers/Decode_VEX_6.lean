-- Generated; do not edit.
import X86.Runtime
import X86.Cpuid
import X86.Helpers.Fetch_Operand_Bytes
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.Instruction_Context
import X86.Helpers.Mem_Fetch
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Std.Bits.Add_int
import X86.Helpers.Unimplemented_Feature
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
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.__Physical_Mem_Fetch.Binding σ]
  [X86.__Trace_Physical_Mem.Binding σ]
  [X86.Config.Value.Feature_4G_Limit_Treated_As_Flat_Segment]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]
  [X86.Accelerate (X86.Helpers.Mem_Fetch.source (σ := σ))]

def Decode_VEX_6
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← In_64Bit_Mode) then
    let _opcode : Bits 8 ← Mem_Fetch ip 8
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000001 0x00000000 0b10 0b11100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000001 0x00000000 0b10 0b11101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b00011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b00101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b01000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10001)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11110)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01001)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01010)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b11 0b11000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b00 0b00100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b00 0b00111)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b00 0b10111)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b10 0b00101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b10 0b01011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b00100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b00101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b01000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b01010)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b01111)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b10011)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00000)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00001)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00010)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00011)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00100)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b01000)
    if (not reported) then
      reported := (← CPUID_Bit 0x80000001 0x00000000 0b10 0b01011)
    if (not reported) then
      reported := (← CPUID_Bit 0x80000001 0x00000000 0b10 0b10000)
    if (not reported) then
      liftM (Report_Invalid_Opcode)
  Unimplemented_Feature "unselected Decode_VEX_6 instruction" false true

end X86.Helpers
