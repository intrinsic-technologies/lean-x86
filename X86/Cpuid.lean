-- Generated; do not edit.
import X86.Runtime
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86

structure CPUID_Feature where
  leaf : Bits 32
  subleaf : Bits 32
  register : Bits 2
  bit : Bits 5
  deriving Repr, DecidableEq, Inhabited

class Get_CPUID_Value.Binding (σ : Type) where
  call (eax ecx : Bits 32) :
    Runtime.SpecM Empty (State σ) ((Bits 32 × Bits 32 × Bits 32 × Bits 32))

attribute [nospecialize] Get_CPUID_Value.Binding

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]

def Get_CPUID_Value
    (eax ecx : Bits 32) :
    Runtime.SpecM Empty (State σ) (Bits 32 × Bits 32 × Bits 32 × Bits 32) := do
  Get_CPUID_Value.Binding.call eax ecx

def CPUID_MTRR_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b01100 } : CPUID_Feature)

def CPUID_PAT_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b10000 } : CPUID_Feature)

def CPUID_LAM_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b00, bit := 0b11010 } : CPUID_Feature)

def CPUID_LA57_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b10000 } : CPUID_Feature)

def CPUID_LZCNT_Encoding : CPUID_Feature := ({ leaf := 0x80000001, subleaf := 0x00000000, register := 0b10, bit := 0b00101 } : CPUID_Feature)

def CPUID_CMPXCHG16B_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b10, bit := 0b01101 } : CPUID_Feature)

def CPUID_CLFLUSH_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b10011 } : CPUID_Feature)

def CPUID_APX_F_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b11, bit := 0b10101 } : CPUID_Feature)

def CPUID_PTTT_Encoding : CPUID_Feature := ({ leaf := 0x00000014, subleaf := 0x00000000, register := 0b01, bit := 0b01001 } : CPUID_Feature)

def CPUID_CET_SS_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b00111 } : CPUID_Feature)

def CPUID_CET_IBT_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b11, bit := 0b10100 } : CPUID_Feature)

def CPUID_DE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00010 } : CPUID_Feature)

def CPUID_FRED_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b00, bit := 0b10001 } : CPUID_Feature)

def CPUID_FSGSBASE_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b00000 } : CPUID_Feature)

def CPUID_FXSR_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b11000 } : CPUID_Feature)

def CPUID_KEY_LOCKER_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b10111 } : CPUID_Feature)

def CPUID_MCE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00111 } : CPUID_Feature)

def CPUID_PAE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00110 } : CPUID_Feature)

def CPUID_PCID_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b10, bit := 0b10001 } : CPUID_Feature)

def CPUID_PGE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b01101 } : CPUID_Feature)

def CPUID_PKS_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b11111 } : CPUID_Feature)

def CPUID_PKU_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b00011 } : CPUID_Feature)

def CPUID_PSE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00011 } : CPUID_Feature)

def CPUID_RTM_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b01011 } : CPUID_Feature)

def CPUID_SMAP_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b10100 } : CPUID_Feature)

def CPUID_SMEP_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b00111 } : CPUID_Feature)

def CPUID_SMX_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b10, bit := 0b00110 } : CPUID_Feature)

def CPUID_SSE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b11001 } : CPUID_Feature)

def CPUID_SSE2_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b11010 } : CPUID_Feature)

def CPUID_MMX_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b10111 } : CPUID_Feature)

def CPUID_TRIGGER_DR_MATCH_Encoding : CPUID_Feature := ({ leaf := 0x00000014, subleaf := 0x00000001, register := 0b10, bit := 0b01111 } : CPUID_Feature)

def CPUID_TSC_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00100 } : CPUID_Feature)

def CPUID_UINTR_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b11, bit := 0b00101 } : CPUID_Feature)

def CPUID_UMIP_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b00010 } : CPUID_Feature)

def CPUID_VME_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b11, bit := 0b00001 } : CPUID_Feature)

def CPUID_VMX_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b10, bit := 0b00101 } : CPUID_Feature)

def CPUID_XSAVE_Encoding : CPUID_Feature := ({ leaf := 0x00000001, subleaf := 0x00000000, register := 0b10, bit := 0b11010 } : CPUID_Feature)

def CPUID_FDP_EXCPTN_ONLY_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b00110 } : CPUID_Feature)

def CPUID_FCS_FDS_DEPRECATION_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b01, bit := 0b01101 } : CPUID_Feature)

def CPUID_INVD_DISABLE_POST_BIOS_DONE_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b00, bit := 0b11110 } : CPUID_Feature)

def CPUID_MSR_IMM_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b10, bit := 0b00101 } : CPUID_Feature)

def CPUID_BUS_LOCK_DETECT_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000000, register := 0b10, bit := 0b11000 } : CPUID_Feature)

def CPUID_LASS_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000001, register := 0b00, bit := 0b00110 } : CPUID_Feature)

def CPUID_UC_LOCK_DISABLE_Encoding : CPUID_Feature := ({ leaf := 0x00000007, subleaf := 0x00000002, register := 0b11, bit := 0b00110 } : CPUID_Feature)

def CPUID_Leaf_Available (leaf subleaf : Bits 32) : Runtime.SpecM Empty (State σ) (Bool) := do
  let (maximum, _, _, _) ← Get_CPUID_Value (if leaf[31 +: 1] == 0b0 then 0x00000000 else 0x80000000) 0x00000000
  if (decide (Unsigned leaf > Unsigned maximum)) then
    return false
  if (leaf == 0x00000007) then
    let (last_subleaf, _, _, _) ← Get_CPUID_Value leaf 0x00000000
    return decide (Unsigned subleaf ≤ Unsigned last_subleaf)
  else
    if (leaf == 0x0000000D) then
      let (_, _, xsave, _) ← Get_CPUID_Value 0x00000001 0x00000000
      return xsave[26 +: 1] == 0b1
    else
      if (leaf == 0x00000014) then
        let (_, features, _, _) ← Get_CPUID_Value 0x00000007 0x00000000
        if (features[25 +: 1] == 0b0) then
          return false
        let (last_subleaf, _, _, _) ← Get_CPUID_Value leaf 0x00000000
        return decide (Unsigned subleaf ≤ Unsigned last_subleaf)
      else
        if (leaf == 0x0000001E) then
          let (_, _, _, amx) ← Get_CPUID_Value 0x00000007 0x00000000
          if (amx[24 +: 1] == 0b0) then
            return false
          let (last_subleaf, _, _, _) ← Get_CPUID_Value leaf 0x00000000
          return decide (Unsigned subleaf ≤ Unsigned last_subleaf)
        else
          if (leaf == 0x00000024) then
            let (last_leaf7_subleaf, _, _, _) ← Get_CPUID_Value 0x00000007 0x00000000
            if (decide (Unsigned last_leaf7_subleaf < 1)) then
              return false
            let (_, _, _, avx10) ← Get_CPUID_Value 0x00000007 0x00000001
            if (avx10[19 +: 1] == 0b0) then
              return false
            let (last_subleaf, _, _, _) ← Get_CPUID_Value leaf 0x00000000
            return decide (Unsigned subleaf ≤ Unsigned last_subleaf)
          else
            return true

def Decode_CPUID_Feature
    (feature : CPUID_Feature) (eax ebx ecx edx : Bits 32) :
    Except (Runtime.Error Empty) (Bool) := do
  let reported : Bits 32 := if feature.register == 0b00 then eax else if feature.register == 0b01 then ebx else if feature.register == 0b10 then ecx else edx
  return reported[Unsigned feature.bit +: 1] == 0b1

def Read_CPUID_Feature (feature : CPUID_Feature) : Runtime.SpecM Empty (State σ) (Bool) := do
  if (not (← CPUID_Leaf_Available feature.leaf feature.subleaf)) then
    return false
  let (eax, ebx, ecx, edx) ← Get_CPUID_Value feature.leaf feature.subleaf
  return (← Decode_CPUID_Feature feature eax ebx ecx edx)

def CPUID_Bit
    (leaf subleaf : Bits 32) (register : Bits 2) (bit : Bits 5) :
    Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature ({ leaf := leaf, subleaf := subleaf, register := register, bit := bit } : CPUID_Feature)))

def CPUID_MTRR  : Runtime.SpecM Empty (State σ) (Bool) := do
  return (← Read_CPUID_Feature CPUID_MTRR_Encoding)

def CPUID_PAT  : Runtime.SpecM Empty (State σ) (Bool) := do
  return (← Read_CPUID_Feature CPUID_PAT_Encoding)

def CPUID_LAM  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_LAM_Encoding))

def CPUID_LA57  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_LA57_Encoding))

def CPUID_LZCNT  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_LZCNT_Encoding))

def CPUID_CMPXCHG16B  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_CMPXCHG16B_Encoding))

def CPUID_CLFLUSH  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_CLFLUSH_Encoding))

def CPUID_APX_F  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_APX_F_Encoding))

def CPUID_PTTT  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PTTT_Encoding))

def CPUID_CET_SS  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_CET_SS_Encoding))

def CPUID_CET_IBT  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_CET_IBT_Encoding))

def CPUID_DE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_DE_Encoding))

def CPUID_FRED  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_FRED_Encoding))

def CPUID_FSGSBASE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_FSGSBASE_Encoding))

def CPUID_FXSR  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_FXSR_Encoding))

def CPUID_KEY_LOCKER  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_KEY_LOCKER_Encoding))

def CPUID_MCE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_MCE_Encoding))

def CPUID_PAE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PAE_Encoding))

def CPUID_PCID  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PCID_Encoding))

def CPUID_PGE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PGE_Encoding))

def CPUID_PKS  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PKS_Encoding))

def CPUID_PKU  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PKU_Encoding))

def CPUID_PSE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_PSE_Encoding))

def CPUID_RTM  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_RTM_Encoding))

def CPUID_SMAP  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_SMAP_Encoding))

def CPUID_SMEP  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_SMEP_Encoding))

def CPUID_SMX  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_SMX_Encoding))

def CPUID_SSE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_SSE_Encoding))

def CPUID_SSE2  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_SSE2_Encoding))

def CPUID_MMX  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_MMX_Encoding))

def CPUID_TRIGGER_DR_MATCH  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_TRIGGER_DR_MATCH_Encoding))

def CPUID_TSC  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_TSC_Encoding))

def CPUID_UINTR  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_UINTR_Encoding))

def CPUID_UMIP  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_UMIP_Encoding))

def CPUID_VME  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_VME_Encoding))

def CPUID_VMX  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_VMX_Encoding))

def CPUID_XSAVE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_XSAVE_Encoding))

def CPUID_FDP_EXCPTN_ONLY  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_FDP_EXCPTN_ONLY_Encoding))

def CPUID_FCS_FDS_DEPRECATION  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_FCS_FDS_DEPRECATION_Encoding))

def CPUID_INVD_DISABLE_POST_BIOS_DONE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_INVD_DISABLE_POST_BIOS_DONE_Encoding))

def CPUID_MSR_IMM  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_MSR_IMM_Encoding))

def CPUID_BUS_LOCK_DETECT  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_BUS_LOCK_DETECT_Encoding))

def CPUID_LASS  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_LASS_Encoding))

def CPUID_UC_LOCK_DISABLE  : Runtime.SpecM Exception (State σ) (Bool) := do
  return (← Runtime.liftNoSourceException (Read_CPUID_Feature CPUID_UC_LOCK_DISABLE_Encoding))

-- Initialize address-width configuration from CPUID (SDM 093 Vol. 3A 5.1.4).
def CPUID_Physical_Address_Width  : Runtime.SpecM Exception (State σ) (Int) := do
  if (not (← Runtime.liftNoSourceException (CPUID_Leaf_Available 0x80000008 0x00000000))) then
    if (← CPUID_PAE) then
      return 36
    else
      return 32
  let (reported, _, _, _) ← Runtime.liftNoSourceException (Get_CPUID_Value 0x80000008 0x00000000)
  let width : Int := Unsigned reported[7:0]
  Runtime.assert (width ≤ 52)
  return width

def CPUID_Linear_Address_Width  : Runtime.SpecM Exception (State σ) (Int) := do
  if (not (← Runtime.liftNoSourceException (CPUID_Leaf_Available 0x80000008 0x00000000))) then
    return 32
  let (reported, _, _, _) ← Runtime.liftNoSourceException (Get_CPUID_Value 0x80000008 0x00000000)
  return Unsigned reported[15:8]

def CPUID_Cache_Line_Size (without_clflush : Int) : Runtime.SpecM Exception (State σ) (Int) := do
  Runtime.assert (← Runtime.liftNoSourceException (CPUID_Leaf_Available 0x00000001 0x00000000))
  let (_, reported, _, features) ← Runtime.liftNoSourceException (Get_CPUID_Value 0x00000001 0x00000000)
  if (features[19 +: 1] == 0b0) then
    Runtime.assert ((without_clflush in {(1 : Int)..(2048 : Int)}))
    return without_clflush
  let bytes : Int := 8 * Unsigned reported[15:8]
  Runtime.assert (bytes > 0)
  return bytes

end X86
