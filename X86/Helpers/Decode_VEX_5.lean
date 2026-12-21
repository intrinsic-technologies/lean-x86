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

def Decode_VEX_5
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← In_64Bit_Mode) then
    let opcode : Bits 8 ← Mem_Fetch ip 8
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    if (← (do
      let __check492 : Int := Unsigned opcode
      pure ((__check492 == (32 : Int)) || (__check492 == (33 : Int)) || (__check492 == (34 : Int)) || (__check492 == (35 : Int))))) then
      let _ ← Mem_Fetch (← Std.Bits.Add_int (n := 64) ip 1) 8
    if (← (do
      let __check493 : Int := Unsigned opcode
      pure ((__check493 == (112 : Int)) || (__check493 == (113 : Int)) || (__check493 == (114 : Int)) || (__check493 == (115 : Int)) || (__check493 == (164 : Int)) || (__check493 == (172 : Int)) || (__check493 == (186 : Int)) || (__check493 == (194 : Int)) || (__check493 == (196 : Int)) || (__check493 == (197 : Int)) || (__check493 == (198 : Int))))) then
      Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (← (do
      let __check494 : Int := Unsigned opcode
      pure ((__check494 == (128 : Int)) || (__check494 == (129 : Int)) || (__check494 == (130 : Int)) || (__check494 == (131 : Int)) || (__check494 == (132 : Int)) || (__check494 == (133 : Int)) || (__check494 == (134 : Int)) || (__check494 == (135 : Int)) || (__check494 == (136 : Int)) || (__check494 == (137 : Int)) || (__check494 == (138 : Int)) || (__check494 == (139 : Int)) || (__check494 == (140 : Int)) || (__check494 == (141 : Int)) || (__check494 == (142 : Int)) || (__check494 == (143 : Int))))) then
      Fetch_Immediate (← Std.Bits.Add_int (n := 64) ip 1) 32
    if (not (← (do
      let __check495 : Int := Unsigned opcode
      pure ((__check495 == (4 : Int)) || (__check495 == (5 : Int)) || (__check495 == (6 : Int)) || (__check495 == (7 : Int)) || (__check495 == (8 : Int)) || (__check495 == (9 : Int)) || (__check495 == (10 : Int)) || (__check495 == (11 : Int)) || (__check495 == (12 : Int)) || (__check495 == (14 : Int)) || (__check495 == (15 : Int)) || (__check495 == (32 : Int)) || (__check495 == (33 : Int)) || (__check495 == (34 : Int)) || (__check495 == (35 : Int)) || (__check495 == (36 : Int)) || (__check495 == (37 : Int)) || (__check495 == (38 : Int)) || (__check495 == (39 : Int)) || (__check495 == (48 : Int)) || (__check495 == (49 : Int)) || (__check495 == (50 : Int)) || (__check495 == (51 : Int)) || (__check495 == (52 : Int)) || (__check495 == (53 : Int)) || (__check495 == (54 : Int)) || (__check495 == (55 : Int)) || (__check495 == (56 : Int)) || (__check495 == (57 : Int)) || (__check495 == (58 : Int)) || (__check495 == (59 : Int)) || (__check495 == (60 : Int)) || (__check495 == (61 : Int)) || (__check495 == (62 : Int)) || (__check495 == (63 : Int)) || (__check495 == (112 : Int)) || (__check495 == (113 : Int)) || (__check495 == (114 : Int)) || (__check495 == (115 : Int)) || (__check495 == (119 : Int)) || (__check495 == (128 : Int)) || (__check495 == (129 : Int)) || (__check495 == (130 : Int)) || (__check495 == (131 : Int)) || (__check495 == (132 : Int)) || (__check495 == (133 : Int)) || (__check495 == (134 : Int)) || (__check495 == (135 : Int)) || (__check495 == (136 : Int)) || (__check495 == (137 : Int)) || (__check495 == (138 : Int)) || (__check495 == (139 : Int)) || (__check495 == (140 : Int)) || (__check495 == (141 : Int)) || (__check495 == (142 : Int)) || (__check495 == (143 : Int)) || (__check495 == (160 : Int)) || (__check495 == (161 : Int)) || (__check495 == (162 : Int)) || (__check495 == (164 : Int)) || (__check495 == (168 : Int)) || (__check495 == (169 : Int)) || (__check495 == (170 : Int)) || (__check495 == (172 : Int)) || (__check495 == (186 : Int)) || (__check495 == (194 : Int)) || (__check495 == (196 : Int)) || (__check495 == (197 : Int)) || (__check495 == (198 : Int)) || (__check495 == (200 : Int)) || (__check495 == (201 : Int)) || (__check495 == (202 : Int)) || (__check495 == (203 : Int)) || (__check495 == (204 : Int)) || (__check495 == (205 : Int)) || (__check495 == (206 : Int)) || (__check495 == (207 : Int)))))) then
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
  Unimplemented_Feature "unselected Decode_VEX_5 instruction" false true

end X86.Helpers
