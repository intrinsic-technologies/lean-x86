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

def Decode_VEX_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← In_64Bit_Mode) then
    let opcode : Bits 8 ← Mem_Fetch ip 8
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    if (← (do
      let __check488 : Int := Unsigned opcode
      pure ((__check488 == (32 : Int)) || (__check488 == (33 : Int)) || (__check488 == (34 : Int)) || (__check488 == (35 : Int))))) then
      let _ ← Mem_Fetch (← Std.Bits.Add_int (n := 64) ip 1) 8
    if (← (do
      let __check489 : Int := Unsigned opcode
      pure ((__check489 == (112 : Int)) || (__check489 == (113 : Int)) || (__check489 == (114 : Int)) || (__check489 == (115 : Int)) || (__check489 == (164 : Int)) || (__check489 == (172 : Int)) || (__check489 == (186 : Int)) || (__check489 == (194 : Int)) || (__check489 == (196 : Int)) || (__check489 == (197 : Int)) || (__check489 == (198 : Int))))) then
      Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (← (do
      let __check490 : Int := Unsigned opcode
      pure ((__check490 == (128 : Int)) || (__check490 == (129 : Int)) || (__check490 == (130 : Int)) || (__check490 == (131 : Int)) || (__check490 == (132 : Int)) || (__check490 == (133 : Int)) || (__check490 == (134 : Int)) || (__check490 == (135 : Int)) || (__check490 == (136 : Int)) || (__check490 == (137 : Int)) || (__check490 == (138 : Int)) || (__check490 == (139 : Int)) || (__check490 == (140 : Int)) || (__check490 == (141 : Int)) || (__check490 == (142 : Int)) || (__check490 == (143 : Int))))) then
      Fetch_Immediate (← Std.Bits.Add_int (n := 64) ip 1) 32
    if (not (← (do
      let __check491 : Int := Unsigned opcode
      pure ((__check491 == (4 : Int)) || (__check491 == (5 : Int)) || (__check491 == (6 : Int)) || (__check491 == (7 : Int)) || (__check491 == (8 : Int)) || (__check491 == (9 : Int)) || (__check491 == (10 : Int)) || (__check491 == (11 : Int)) || (__check491 == (12 : Int)) || (__check491 == (14 : Int)) || (__check491 == (15 : Int)) || (__check491 == (32 : Int)) || (__check491 == (33 : Int)) || (__check491 == (34 : Int)) || (__check491 == (35 : Int)) || (__check491 == (36 : Int)) || (__check491 == (37 : Int)) || (__check491 == (38 : Int)) || (__check491 == (39 : Int)) || (__check491 == (48 : Int)) || (__check491 == (49 : Int)) || (__check491 == (50 : Int)) || (__check491 == (51 : Int)) || (__check491 == (52 : Int)) || (__check491 == (53 : Int)) || (__check491 == (54 : Int)) || (__check491 == (55 : Int)) || (__check491 == (56 : Int)) || (__check491 == (57 : Int)) || (__check491 == (58 : Int)) || (__check491 == (59 : Int)) || (__check491 == (60 : Int)) || (__check491 == (61 : Int)) || (__check491 == (62 : Int)) || (__check491 == (63 : Int)) || (__check491 == (112 : Int)) || (__check491 == (113 : Int)) || (__check491 == (114 : Int)) || (__check491 == (115 : Int)) || (__check491 == (119 : Int)) || (__check491 == (128 : Int)) || (__check491 == (129 : Int)) || (__check491 == (130 : Int)) || (__check491 == (131 : Int)) || (__check491 == (132 : Int)) || (__check491 == (133 : Int)) || (__check491 == (134 : Int)) || (__check491 == (135 : Int)) || (__check491 == (136 : Int)) || (__check491 == (137 : Int)) || (__check491 == (138 : Int)) || (__check491 == (139 : Int)) || (__check491 == (140 : Int)) || (__check491 == (141 : Int)) || (__check491 == (142 : Int)) || (__check491 == (143 : Int)) || (__check491 == (160 : Int)) || (__check491 == (161 : Int)) || (__check491 == (162 : Int)) || (__check491 == (164 : Int)) || (__check491 == (168 : Int)) || (__check491 == (169 : Int)) || (__check491 == (170 : Int)) || (__check491 == (172 : Int)) || (__check491 == (186 : Int)) || (__check491 == (194 : Int)) || (__check491 == (196 : Int)) || (__check491 == (197 : Int)) || (__check491 == (198 : Int)) || (__check491 == (200 : Int)) || (__check491 == (201 : Int)) || (__check491 == (202 : Int)) || (__check491 == (203 : Int)) || (__check491 == (204 : Int)) || (__check491 == (205 : Int)) || (__check491 == (206 : Int)) || (__check491 == (207 : Int)))))) then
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
  Unimplemented_Feature "unselected Decode_VEX_1 instruction" false true

end X86.Helpers
