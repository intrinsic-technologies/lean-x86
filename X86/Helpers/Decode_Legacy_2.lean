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
import X86.Helpers.VMX_Operation_Type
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

def Fault_Decode_Legacy_2_1
    (ip : Bits 64) (context : Instruction_Context) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- Intel SDM 325462-093, blank opcode-map encodings are reserved (PDF2996, PDF3006, PDF3011-3017), reserved opcode #UD Vol.3A7-32 (PDF3382)
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← (do
    let __check460 : Int := Unsigned opcode
    pure ((__check460 == (0 : Int)) || (__check460 == (1 : Int)) || (__check460 == (2 : Int)) || (__check460 == (3 : Int)) || (__check460 == (4 : Int)) || (__check460 == (5 : Int)) || (__check460 == (6 : Int)) || (__check460 == (7 : Int)) || (__check460 == (8 : Int)) || (__check460 == (9 : Int)) || (__check460 == (10 : Int)) || (__check460 == (11 : Int)) || (__check460 == (28 : Int)) || (__check460 == (29 : Int)) || (__check460 == (30 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b01001)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check461 : Int := Unsigned opcode
    pure ((__check461 == (12 : Int)) || (__check461 == (13 : Int)) || (__check461 == (14 : Int)) || (__check461 == (15 : Int)) || (__check461 == (17 : Int)) || (__check461 == (18 : Int)) || (__check461 == (19 : Int)) || (__check461 == (22 : Int)) || (__check461 == (24 : Int)) || (__check461 == (25 : Int)) || (__check461 == (26 : Int)) || (__check461 == (27 : Int)) || (__check461 == (31 : Int)) || (__check461 == (38 : Int)) || (__check461 == (39 : Int)) || (__check461 == (44 : Int)) || (__check461 == (45 : Int)) || (__check461 == (46 : Int)) || (__check461 == (47 : Int)) || (__check461 == (54 : Int)) || (__check461 == (66 : Int)) || (__check461 == (67 : Int)) || (__check461 == (68 : Int)) || (__check461 == (69 : Int)) || (__check461 == (70 : Int)) || (__check461 == (71 : Int)) || (__check461 == (72 : Int)) || (__check461 == (73 : Int)) || (__check461 == (74 : Int)) || (__check461 == (75 : Int)) || (__check461 == (76 : Int)) || (__check461 == (77 : Int)) || (__check461 == (78 : Int)) || (__check461 == (79 : Int)) || (__check461 == (80 : Int)) || (__check461 == (81 : Int)) || (__check461 == (82 : Int)) || (__check461 == (83 : Int)) || (__check461 == (84 : Int)) || (__check461 == (85 : Int)) || (__check461 == (86 : Int)) || (__check461 == (87 : Int)) || (__check461 == (88 : Int)) || (__check461 == (89 : Int)) || (__check461 == (90 : Int)) || (__check461 == (91 : Int)) || (__check461 == (92 : Int)) || (__check461 == (93 : Int)) || (__check461 == (94 : Int)) || (__check461 == (95 : Int)) || (__check461 == (96 : Int)) || (__check461 == (97 : Int)) || (__check461 == (98 : Int)) || (__check461 == (99 : Int)) || (__check461 == (100 : Int)) || (__check461 == (101 : Int)) || (__check461 == (102 : Int)) || (__check461 == (103 : Int)) || (__check461 == (104 : Int)) || (__check461 == (105 : Int)) || (__check461 == (106 : Int)) || (__check461 == (107 : Int)) || (__check461 == (108 : Int)) || (__check461 == (109 : Int)) || (__check461 == (110 : Int)) || (__check461 == (111 : Int)) || (__check461 == (112 : Int)) || (__check461 == (113 : Int)) || (__check461 == (114 : Int)) || (__check461 == (115 : Int)) || (__check461 == (116 : Int)) || (__check461 == (117 : Int)) || (__check461 == (118 : Int)) || (__check461 == (119 : Int)) || (__check461 == (120 : Int)) || (__check461 == (121 : Int)) || (__check461 == (122 : Int)) || (__check461 == (123 : Int)) || (__check461 == (124 : Int)) || (__check461 == (125 : Int)) || (__check461 == (126 : Int)) || (__check461 == (127 : Int)) || (__check461 == (131 : Int)) || (__check461 == (132 : Int)) || (__check461 == (133 : Int)) || (__check461 == (134 : Int)) || (__check461 == (135 : Int)) || (__check461 == (136 : Int)) || (__check461 == (137 : Int)) || (__check461 == (140 : Int)) || (__check461 == (141 : Int)) || (__check461 == (142 : Int)) || (__check461 == (143 : Int)) || (__check461 == (144 : Int)) || (__check461 == (145 : Int)) || (__check461 == (146 : Int)) || (__check461 == (147 : Int)) || (__check461 == (148 : Int)) || (__check461 == (149 : Int)) || (__check461 == (150 : Int)) || (__check461 == (151 : Int)) || (__check461 == (152 : Int)) || (__check461 == (153 : Int)) || (__check461 == (154 : Int)) || (__check461 == (155 : Int)) || (__check461 == (156 : Int)) || (__check461 == (157 : Int)) || (__check461 == (158 : Int)) || (__check461 == (159 : Int)) || (__check461 == (160 : Int)) || (__check461 == (161 : Int)) || (__check461 == (162 : Int)) || (__check461 == (163 : Int)) || (__check461 == (164 : Int)) || (__check461 == (165 : Int)) || (__check461 == (166 : Int)) || (__check461 == (167 : Int)) || (__check461 == (168 : Int)) || (__check461 == (169 : Int)) || (__check461 == (170 : Int)) || (__check461 == (171 : Int)) || (__check461 == (172 : Int)) || (__check461 == (173 : Int)) || (__check461 == (174 : Int)) || (__check461 == (175 : Int)) || (__check461 == (176 : Int)) || (__check461 == (177 : Int)) || (__check461 == (178 : Int)) || (__check461 == (179 : Int)) || (__check461 == (180 : Int)) || (__check461 == (181 : Int)) || (__check461 == (182 : Int)) || (__check461 == (183 : Int)) || (__check461 == (184 : Int)) || (__check461 == (185 : Int)) || (__check461 == (186 : Int)) || (__check461 == (187 : Int)) || (__check461 == (188 : Int)) || (__check461 == (189 : Int)) || (__check461 == (190 : Int)) || (__check461 == (191 : Int)) || (__check461 == (192 : Int)) || (__check461 == (193 : Int)) || (__check461 == (194 : Int)) || (__check461 == (195 : Int)) || (__check461 == (196 : Int)) || (__check461 == (197 : Int)) || (__check461 == (198 : Int)) || (__check461 == (199 : Int)) || (__check461 == (206 : Int)) || (__check461 == (208 : Int)) || (__check461 == (209 : Int)) || (__check461 == (210 : Int)) || (__check461 == (211 : Int)) || (__check461 == (212 : Int)) || (__check461 == (213 : Int)) || (__check461 == (214 : Int)) || (__check461 == (215 : Int)) || (__check461 == (217 : Int)) || (__check461 == (218 : Int)) || (__check461 == (224 : Int)) || (__check461 == (225 : Int)) || (__check461 == (226 : Int)) || (__check461 == (227 : Int)) || (__check461 == (228 : Int)) || (__check461 == (229 : Int)) || (__check461 == (230 : Int)) || (__check461 == (231 : Int)) || (__check461 == (232 : Int)) || (__check461 == (233 : Int)) || (__check461 == (234 : Int)) || (__check461 == (235 : Int)) || (__check461 == (236 : Int)) || (__check461 == (237 : Int)) || (__check461 == (238 : Int)) || (__check461 == (239 : Int)) || (__check461 == (242 : Int)) || (__check461 == (243 : Int)) || (__check461 == (244 : Int)) || (__check461 == (247 : Int)) || (__check461 == (253 : Int)) || (__check461 == (254 : Int)) || (__check461 == (255 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    liftM (Report_Invalid_Opcode)
  if (← (do
    let __check462 : Int := Unsigned opcode
    pure ((__check462 == (16 : Int)) || (__check462 == (20 : Int)) || (__check462 == (21 : Int)) || (__check462 == (23 : Int)) || (__check462 == (32 : Int)) || (__check462 == (33 : Int)) || (__check462 == (34 : Int)) || (__check462 == (35 : Int)) || (__check462 == (36 : Int)) || (__check462 == (37 : Int)) || (__check462 == (40 : Int)) || (__check462 == (41 : Int)) || (__check462 == (42 : Int)) || (__check462 == (43 : Int)) || (__check462 == (48 : Int)) || (__check462 == (49 : Int)) || (__check462 == (50 : Int)) || (__check462 == (51 : Int)) || (__check462 == (52 : Int)) || (__check462 == (53 : Int)) || (__check462 == (56 : Int)) || (__check462 == (57 : Int)) || (__check462 == (58 : Int)) || (__check462 == (59 : Int)) || (__check462 == (60 : Int)) || (__check462 == (61 : Int)) || (__check462 == (62 : Int)) || (__check462 == (63 : Int)) || (__check462 == (64 : Int)) || (__check462 == (65 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10011)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check463 : Int := Unsigned opcode
    pure ((__check463 == (55 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10100)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check464 : Int := Unsigned opcode
    pure ((__check464 == (128 : Int)) || (__check464 == (129 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← (do if (← get).VMX_Operation_Mode == VMX_Operation_Type.VMX_Non_Root then pure true else pure (← CPUID_Bit 0x00000001 0x00000000 0b10 0b00101)))) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check465 : Int := Unsigned opcode
    pure ((__check465 == (130 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b01 0b01010)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check466 : Int := Unsigned opcode
    pure ((__check466 == (138 : Int)) || (__check466 == (139 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000001 0b00 0b11111)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check467 : Int := Unsigned opcode
    pure ((__check467 == (200 : Int)) || (__check467 == (201 : Int)) || (__check467 == (202 : Int)) || (__check467 == (203 : Int)) || (__check467 == (204 : Int)) || (__check467 == (205 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11101)) then
      liftM (Report_Invalid_Opcode)

def Fault_Decode_Legacy_2_2
    (ip : Bits 64) (context : Instruction_Context) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- Intel SDM 325462-093, blank opcode-map encodings are reserved (PDF2996, PDF3006, PDF3011-3017), reserved opcode #UD Vol.3A7-32 (PDF3382)
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← (do
    let __check468 : Int := Unsigned opcode
    pure ((__check468 == (207 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01000)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check469 : Int := Unsigned opcode
    pure ((__check469 == (216 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← (do if (← (do if (← CPUID_Bit 0x00000007 0x00000000 0b10 0b10111) then pure ((← CR4.KL) == 0b1) else pure false)) then pure (← (do if not (← CPUID_Bit 0x00000019 0x00000000 0b01 0b00000) then pure true else pure (← CPUID_Bit 0x00000019 0x00000000 0b01 0b00010))) else pure false))) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check470 : Int := Unsigned opcode
    pure ((__check470 == (219 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b11001)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check471 : Int := Unsigned opcode
    pure ((__check471 == (220 : Int)) || (__check471 == (221 : Int)) || (__check471 == (222 : Int)) || (__check471 == (223 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000001 0x00000000 0b10 0b11001)
    if (not reported) then
      reported := (← (do if (← CPUID_Bit 0x00000007 0x00000000 0b10 0b10111) then pure ((← CR4.KL) == 0b1) else pure false))
    if (not reported) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check472 : Int := Unsigned opcode
    pure ((__check472 == (240 : Int)) || (__check472 == (241 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10110)
    if (not reported) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check473 : Int := Unsigned opcode
    pure ((__check473 == (245 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b10 0b00111)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check474 : Int := Unsigned opcode
    pure ((__check474 == (246 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b01 0b10011)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b00111)
    if (not reported) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check475 : Int := Unsigned opcode
    pure ((__check475 == (248 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    let mut reported : Bool := false
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b11100)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000000 0b10 0b11101)
    if (not reported) then
      reported := (← CPUID_Bit 0x00000007 0x00000001 0b11 0b01111)
    if (not reported) then
      liftM (Report_Invalid_Opcode)

def Fault_Decode_Legacy_2_3
    (ip : Bits 64) (context : Instruction_Context) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- Intel SDM 325462-093, blank opcode-map encodings are reserved (PDF2996, PDF3006, PDF3011-3017), reserved opcode #UD Vol.3A7-32 (PDF3382)
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← (do
    let __check476 : Int := Unsigned opcode
    pure ((__check476 == (249 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b10 0b11011)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check477 : Int := Unsigned opcode
    pure ((__check477 == (250 : Int)) || (__check477 == (251 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← (do if (← CPUID_Bit 0x00000007 0x00000000 0b10 0b10111) then pure ((← CR4.KL) == 0b1) else pure false))) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check478 : Int := Unsigned opcode
    pure ((__check478 == (252 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 0
    if (not (← CPUID_Bit 0x00000007 0x00000001 0b00 0b00011)) then
      liftM (Report_Invalid_Opcode)

def Decode_Legacy_2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if (← In_64Bit_Mode) then
    let opcode : Bits 8 ← Mem_Fetch ip 8
    Fault_Decode_Legacy_2_1 ip context opcode
    Fault_Decode_Legacy_2_2 ip context opcode
    Fault_Decode_Legacy_2_3 ip context opcode
  Unimplemented_Feature "unselected Decode_Legacy_2 instruction" false true

end X86.Helpers
