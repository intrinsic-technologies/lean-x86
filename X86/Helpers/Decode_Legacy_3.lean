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

def Fault_Decode_Legacy_3_1
    (ip : Bits 64) (context : Instruction_Context) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- Intel SDM 325462-093, blank opcode-map encodings are reserved (PDF2996, PDF3006, PDF3011-3017), reserved opcode #UD Vol.3A7-32 (PDF3382)
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← (do
    let __check479 : Int := Unsigned opcode
    pure ((__check479 == (0 : Int)) || (__check479 == (1 : Int)) || (__check479 == (2 : Int)) || (__check479 == (3 : Int)) || (__check479 == (4 : Int)) || (__check479 == (5 : Int)) || (__check479 == (6 : Int)) || (__check479 == (7 : Int)) || (__check479 == (16 : Int)) || (__check479 == (17 : Int)) || (__check479 == (18 : Int)) || (__check479 == (19 : Int)) || (__check479 == (24 : Int)) || (__check479 == (25 : Int)) || (__check479 == (26 : Int)) || (__check479 == (27 : Int)) || (__check479 == (28 : Int)) || (__check479 == (29 : Int)) || (__check479 == (30 : Int)) || (__check479 == (31 : Int)) || (__check479 == (35 : Int)) || (__check479 == (36 : Int)) || (__check479 == (37 : Int)) || (__check479 == (38 : Int)) || (__check479 == (39 : Int)) || (__check479 == (40 : Int)) || (__check479 == (41 : Int)) || (__check479 == (42 : Int)) || (__check479 == (43 : Int)) || (__check479 == (44 : Int)) || (__check479 == (45 : Int)) || (__check479 == (46 : Int)) || (__check479 == (47 : Int)) || (__check479 == (48 : Int)) || (__check479 == (49 : Int)) || (__check479 == (50 : Int)) || (__check479 == (51 : Int)) || (__check479 == (52 : Int)) || (__check479 == (53 : Int)) || (__check479 == (54 : Int)) || (__check479 == (55 : Int)) || (__check479 == (56 : Int)) || (__check479 == (57 : Int)) || (__check479 == (58 : Int)) || (__check479 == (59 : Int)) || (__check479 == (60 : Int)) || (__check479 == (61 : Int)) || (__check479 == (62 : Int)) || (__check479 == (63 : Int)) || (__check479 == (67 : Int)) || (__check479 == (69 : Int)) || (__check479 == (70 : Int)) || (__check479 == (71 : Int)) || (__check479 == (72 : Int)) || (__check479 == (73 : Int)) || (__check479 == (74 : Int)) || (__check479 == (75 : Int)) || (__check479 == (76 : Int)) || (__check479 == (77 : Int)) || (__check479 == (78 : Int)) || (__check479 == (79 : Int)) || (__check479 == (80 : Int)) || (__check479 == (81 : Int)) || (__check479 == (82 : Int)) || (__check479 == (83 : Int)) || (__check479 == (84 : Int)) || (__check479 == (85 : Int)) || (__check479 == (86 : Int)) || (__check479 == (87 : Int)) || (__check479 == (88 : Int)) || (__check479 == (89 : Int)) || (__check479 == (90 : Int)) || (__check479 == (91 : Int)) || (__check479 == (92 : Int)) || (__check479 == (93 : Int)) || (__check479 == (94 : Int)) || (__check479 == (95 : Int)) || (__check479 == (100 : Int)) || (__check479 == (101 : Int)) || (__check479 == (102 : Int)) || (__check479 == (103 : Int)) || (__check479 == (104 : Int)) || (__check479 == (105 : Int)) || (__check479 == (106 : Int)) || (__check479 == (107 : Int)) || (__check479 == (108 : Int)) || (__check479 == (109 : Int)) || (__check479 == (110 : Int)) || (__check479 == (111 : Int)) || (__check479 == (112 : Int)) || (__check479 == (113 : Int)) || (__check479 == (114 : Int)) || (__check479 == (115 : Int)) || (__check479 == (116 : Int)) || (__check479 == (117 : Int)) || (__check479 == (118 : Int)) || (__check479 == (119 : Int)) || (__check479 == (120 : Int)) || (__check479 == (121 : Int)) || (__check479 == (122 : Int)) || (__check479 == (123 : Int)) || (__check479 == (124 : Int)) || (__check479 == (125 : Int)) || (__check479 == (126 : Int)) || (__check479 == (127 : Int)) || (__check479 == (128 : Int)) || (__check479 == (129 : Int)) || (__check479 == (130 : Int)) || (__check479 == (131 : Int)) || (__check479 == (132 : Int)) || (__check479 == (133 : Int)) || (__check479 == (134 : Int)) || (__check479 == (135 : Int)) || (__check479 == (136 : Int)) || (__check479 == (137 : Int)) || (__check479 == (138 : Int)) || (__check479 == (139 : Int)) || (__check479 == (140 : Int)) || (__check479 == (141 : Int)) || (__check479 == (142 : Int)) || (__check479 == (143 : Int)) || (__check479 == (144 : Int)) || (__check479 == (145 : Int)) || (__check479 == (146 : Int)) || (__check479 == (147 : Int)) || (__check479 == (148 : Int)) || (__check479 == (149 : Int)) || (__check479 == (150 : Int)) || (__check479 == (151 : Int)) || (__check479 == (152 : Int)) || (__check479 == (153 : Int)) || (__check479 == (154 : Int)) || (__check479 == (155 : Int)) || (__check479 == (156 : Int)) || (__check479 == (157 : Int)) || (__check479 == (158 : Int)) || (__check479 == (159 : Int)) || (__check479 == (160 : Int)) || (__check479 == (161 : Int)) || (__check479 == (162 : Int)) || (__check479 == (163 : Int)) || (__check479 == (164 : Int)) || (__check479 == (165 : Int)) || (__check479 == (166 : Int)) || (__check479 == (167 : Int)) || (__check479 == (168 : Int)) || (__check479 == (169 : Int)) || (__check479 == (170 : Int)) || (__check479 == (171 : Int)) || (__check479 == (172 : Int)) || (__check479 == (173 : Int)) || (__check479 == (174 : Int)) || (__check479 == (175 : Int)) || (__check479 == (176 : Int)) || (__check479 == (177 : Int)) || (__check479 == (178 : Int)) || (__check479 == (179 : Int)) || (__check479 == (180 : Int)) || (__check479 == (181 : Int)) || (__check479 == (182 : Int)) || (__check479 == (183 : Int)) || (__check479 == (184 : Int)) || (__check479 == (185 : Int)) || (__check479 == (186 : Int)) || (__check479 == (187 : Int)) || (__check479 == (188 : Int)) || (__check479 == (189 : Int)) || (__check479 == (190 : Int)) || (__check479 == (191 : Int)) || (__check479 == (192 : Int)) || (__check479 == (193 : Int)) || (__check479 == (194 : Int)) || (__check479 == (195 : Int)) || (__check479 == (196 : Int)) || (__check479 == (197 : Int)) || (__check479 == (198 : Int)) || (__check479 == (199 : Int)) || (__check479 == (200 : Int)) || (__check479 == (201 : Int)) || (__check479 == (202 : Int)) || (__check479 == (203 : Int)) || (__check479 == (205 : Int)) || (__check479 == (208 : Int)) || (__check479 == (209 : Int)) || (__check479 == (210 : Int)) || (__check479 == (211 : Int)) || (__check479 == (212 : Int)) || (__check479 == (213 : Int)) || (__check479 == (214 : Int)) || (__check479 == (215 : Int)) || (__check479 == (216 : Int)) || (__check479 == (217 : Int)) || (__check479 == (218 : Int)) || (__check479 == (219 : Int)) || (__check479 == (220 : Int)) || (__check479 == (221 : Int)) || (__check479 == (222 : Int)) || (__check479 == (224 : Int)) || (__check479 == (225 : Int)) || (__check479 == (226 : Int)) || (__check479 == (227 : Int)) || (__check479 == (228 : Int)) || (__check479 == (229 : Int)) || (__check479 == (230 : Int)) || (__check479 == (231 : Int)) || (__check479 == (232 : Int)) || (__check479 == (233 : Int)) || (__check479 == (234 : Int)) || (__check479 == (235 : Int)) || (__check479 == (236 : Int)) || (__check479 == (237 : Int)) || (__check479 == (238 : Int)) || (__check479 == (239 : Int)) || (__check479 == (241 : Int)) || (__check479 == (242 : Int)) || (__check479 == (243 : Int)) || (__check479 == (244 : Int)) || (__check479 == (245 : Int)) || (__check479 == (246 : Int)) || (__check479 == (247 : Int)) || (__check479 == (248 : Int)) || (__check479 == (249 : Int)) || (__check479 == (250 : Int)) || (__check479 == (251 : Int)) || (__check479 == (252 : Int)) || (__check479 == (253 : Int)) || (__check479 == (254 : Int)) || (__check479 == (255 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    liftM (Report_Invalid_Opcode)
  if (← (do
    let __check480 : Int := Unsigned opcode
    pure ((__check480 == (8 : Int)) || (__check480 == (9 : Int)) || (__check480 == (10 : Int)) || (__check480 == (11 : Int)) || (__check480 == (12 : Int)) || (__check480 == (13 : Int)) || (__check480 == (14 : Int)) || (__check480 == (20 : Int)) || (__check480 == (21 : Int)) || (__check480 == (22 : Int)) || (__check480 == (23 : Int)) || (__check480 == (32 : Int)) || (__check480 == (33 : Int)) || (__check480 == (34 : Int)) || (__check480 == (64 : Int)) || (__check480 == (65 : Int)) || (__check480 == (66 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10011)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check481 : Int := Unsigned opcode
    pure ((__check481 == (15 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b01001)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check482 : Int := Unsigned opcode
    pure ((__check482 == (68 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b00001)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check483 : Int := Unsigned opcode
    pure ((__check483 == (96 : Int)) || (__check483 == (97 : Int)) || (__check483 == (98 : Int)) || (__check483 == (99 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b10100)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check484 : Int := Unsigned opcode
    pure ((__check484 == (204 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b01 0b11101)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check485 : Int := Unsigned opcode
    pure ((__check485 == (206 : Int)) || (__check485 == (207 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000007 0x00000000 0b10 0b01000)) then
      liftM (Report_Invalid_Opcode)
  if (← (do
    let __check486 : Int := Unsigned opcode
    pure ((__check486 == (223 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000001 0x00000000 0b10 0b11001)) then
      liftM (Report_Invalid_Opcode)

def Fault_Decode_Legacy_3_2
    (ip : Bits 64) (context : Instruction_Context) (opcode : Bits 8) :
    Runtime.SpecM Exception (State σ) Unit := do
  -- Intel SDM 325462-093, blank opcode-map encodings are reserved (PDF2996, PDF3006, PDF3011-3017), reserved opcode #UD Vol.3A7-32 (PDF3382)
  -- #UD when CPUID reports no instruction set that owns the encoding, as Intel SDM pages state (LAHF: #UD If CPUID.80000001H:ECX.LAHF_SAHF_64[0] = 0; POPCNT: #UD If CPUID.01H:ECX.POPCNT[23] = 0); owners are XED records, their bits from XED's cpuid tables, from the manuals where those give none or too few, and, for a feature that a processor may execute without reporting it, the bits of such processors
  if (← (do
    let __check487 : Int := Unsigned opcode
    pure ((__check487 == (240 : Int))))) then
    -- the whole instruction is fetched before its decode fault: faults from fetching the next instruction precede faults from decoding it (Intel SDM 325462-093 Vol.3A 7.9, Table 7-2), and its length follows the opcode maps, not CPUID; the bytes after the opcode are those XED's instruction length decoder reads, or Intel's where they differ
    Fetch_Operand_Bytes (← Std.Bits.Add_int (n := 64) ip 1) context 8
    if (not (← CPUID_Bit 0x00000007 0x00000001 0b00 0b10110)) then
      liftM (Report_Invalid_Opcode)

def Decode_Legacy_3
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  if (← In_64Bit_Mode) then
    let opcode : Bits 8 ← Mem_Fetch ip 8
    Fault_Decode_Legacy_3_1 ip context opcode
    Fault_Decode_Legacy_3_2 ip context opcode
  Unimplemented_Feature "unselected Decode_Legacy_3 instruction" false true

end X86.Helpers
