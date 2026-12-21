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

def Decode_EVEX_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← In_64Bit_Mode) then
    let opcode : Bits 8 ← Mem_Fetch ip 8
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    if (← (do
      let __check452 : Int := Unsigned opcode
      pure ((__check452 == (32 : Int)) || (__check452 == (33 : Int)) || (__check452 == (34 : Int)) || (__check452 == (35 : Int))))) then
      let _ ← Mem_Fetch (← Std.Bits.Add_int (n := 64) ip 1) 8
    if (← (do
      let __check453 : Int := Unsigned opcode
      pure ((__check453 == (112 : Int)) || (__check453 == (113 : Int)) || (__check453 == (114 : Int)) || (__check453 == (115 : Int)) || (__check453 == (164 : Int)) || (__check453 == (172 : Int)) || (__check453 == (186 : Int)) || (__check453 == (194 : Int)) || (__check453 == (196 : Int)) || (__check453 == (197 : Int)) || (__check453 == (198 : Int))))) then
      Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (← (do
      let __check454 : Int := Unsigned opcode
      pure ((__check454 == (128 : Int)) || (__check454 == (129 : Int)) || (__check454 == (130 : Int)) || (__check454 == (131 : Int)) || (__check454 == (132 : Int)) || (__check454 == (133 : Int)) || (__check454 == (134 : Int)) || (__check454 == (135 : Int)) || (__check454 == (136 : Int)) || (__check454 == (137 : Int)) || (__check454 == (138 : Int)) || (__check454 == (139 : Int)) || (__check454 == (140 : Int)) || (__check454 == (141 : Int)) || (__check454 == (142 : Int)) || (__check454 == (143 : Int))))) then
      Fetch_Immediate (← Std.Bits.Add_int (n := 64) ip 1) 32
    if (not (← (do
      let __check455 : Int := Unsigned opcode
      pure ((__check455 == (4 : Int)) || (__check455 == (5 : Int)) || (__check455 == (6 : Int)) || (__check455 == (7 : Int)) || (__check455 == (8 : Int)) || (__check455 == (9 : Int)) || (__check455 == (10 : Int)) || (__check455 == (11 : Int)) || (__check455 == (12 : Int)) || (__check455 == (14 : Int)) || (__check455 == (15 : Int)) || (__check455 == (32 : Int)) || (__check455 == (33 : Int)) || (__check455 == (34 : Int)) || (__check455 == (35 : Int)) || (__check455 == (36 : Int)) || (__check455 == (37 : Int)) || (__check455 == (38 : Int)) || (__check455 == (39 : Int)) || (__check455 == (48 : Int)) || (__check455 == (49 : Int)) || (__check455 == (50 : Int)) || (__check455 == (51 : Int)) || (__check455 == (52 : Int)) || (__check455 == (53 : Int)) || (__check455 == (54 : Int)) || (__check455 == (55 : Int)) || (__check455 == (56 : Int)) || (__check455 == (57 : Int)) || (__check455 == (58 : Int)) || (__check455 == (59 : Int)) || (__check455 == (60 : Int)) || (__check455 == (61 : Int)) || (__check455 == (62 : Int)) || (__check455 == (63 : Int)) || (__check455 == (112 : Int)) || (__check455 == (113 : Int)) || (__check455 == (114 : Int)) || (__check455 == (115 : Int)) || (__check455 == (119 : Int)) || (__check455 == (128 : Int)) || (__check455 == (129 : Int)) || (__check455 == (130 : Int)) || (__check455 == (131 : Int)) || (__check455 == (132 : Int)) || (__check455 == (133 : Int)) || (__check455 == (134 : Int)) || (__check455 == (135 : Int)) || (__check455 == (136 : Int)) || (__check455 == (137 : Int)) || (__check455 == (138 : Int)) || (__check455 == (139 : Int)) || (__check455 == (140 : Int)) || (__check455 == (141 : Int)) || (__check455 == (142 : Int)) || (__check455 == (143 : Int)) || (__check455 == (160 : Int)) || (__check455 == (161 : Int)) || (__check455 == (162 : Int)) || (__check455 == (164 : Int)) || (__check455 == (168 : Int)) || (__check455 == (169 : Int)) || (__check455 == (170 : Int)) || (__check455 == (172 : Int)) || (__check455 == (186 : Int)) || (__check455 == (194 : Int)) || (__check455 == (196 : Int)) || (__check455 == (197 : Int)) || (__check455 == (198 : Int)) || (__check455 == (200 : Int)) || (__check455 == (201 : Int)) || (__check455 == (202 : Int)) || (__check455 == (203 : Int)) || (__check455 == (204 : Int)) || (__check455 == (205 : Int)) || (__check455 == (206 : Int)) || (__check455 == (207 : Int)))))) then
      Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10001)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11010)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11110)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b00001)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b00110)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01110)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b11 0b00010)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b11 0b00011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b11 0b01000)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b11 0b10111)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b00 0b00101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b10 0b01011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b10011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b10101)
    if (not reported) then
      reported := (← CPUID_Bit 0x0000001E 0x00000001 0b00 0b00111)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000024 0x00000001 0b10 0b00010)
    if (not reported) then
      liftM (Report_Invalid_Opcode)
  Unimplemented_Feature "unselected Decode_EVEX_1 instruction" false true

end X86.Helpers
