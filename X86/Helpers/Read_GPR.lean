-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=Read_GPR)
import X86.Runtime
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.Registers
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

variable {σ : Type}

variable
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]

def Read_GPR (rrrrr : Bits 5) (N : Int) : Runtime.SpecM Exception (State σ) (Bits N) := do
  Runtime.assert (0 ≤ N)

  let index : Bits 5 ← do
    if (← In_64Bit_Mode) then
      pure rrrrr
    else
      pure (concatBits (leftSize := 2) (rightSize := 3) (0b00 : Bits 2) rrrrr[2:0])

  match Unsigned index with
  | 0b00000 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RAX) 0 N
  | 0b00001 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RCX) 0 N
  | 0b00010 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RDX) 0 N
  | 0b00011 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RBX) 0 N
  | 0b00100 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RSP) 0 N
  | 0b00101 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RBP) 0 N
  | 0b00110 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RSI) 0 N
  | 0b00111 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← RDI) 0 N
  | 0b01000 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R8) 0 N
  | 0b01001 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R9) 0 N
  | 0b01010 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R10) 0 N
  | 0b01011 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R11) 0 N
  | 0b01100 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R12) 0 N
  | 0b01101 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R13) 0 N
  | 0b01110 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R14) 0 N
  | 0b01111 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R15) 0 N
  | 0b10000 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R16) 0 N
  | 0b10001 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R17) 0 N
  | 0b10010 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R18) 0 N
  | 0b10011 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R19) 0 N
  | 0b10100 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R20) 0 N
  | 0b10101 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R21) 0 N
  | 0b10110 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R22) 0 N
  | 0b10111 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R23) 0 N
  | 0b11000 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R24) 0 N
  | 0b11001 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R25) 0 N
  | 0b11010 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R26) 0 N
  | 0b11011 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R27) 0 N
  | 0b11100 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R28) 0 N
  | 0b11101 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R29) 0 N
  | 0b11110 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R30) 0 N
  | 0b11111 => do
    Runtime.assert (N ≤ 64)
    return Runtime.BitSlice.get (← R31) 0 N
  | _ => throw .unmatchedCase

end X86.Helpers
