-- Generated from data/instruction/STOS-STOSB-STOSW-STOSD-STOSQ.xml; do not edit.
-- Description: data/sdm/STOS-STOSB-STOSW-STOSD-STOSQ.docbook
-- In non-64-bit and default 64-bit mode; stores a byte, word, or doubleword from the AL, AX, or
-- EAX register (respectively) into the destination operand.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?instr=STOS%2FSTOSB%2FSTOSW%2FSTOSD%2FSTOSQ)
import X86.Runtime
import X86.Helpers.Get_Repeat_String_Stride
import X86.Helpers.In_64Bit_Mode
import X86.Helpers.Instruction_Context
import X86.Helpers.Logical_Mem_Write
import X86.Helpers.Memory_Alignment_Type
import X86.Helpers.Memory_Type
import X86.Helpers.Null_Segment
import X86.Helpers.Registers
import X86.Helpers.Report_Invalid_Opcode
import X86.Helpers.Segment
import X86.Helpers.Std.Bits.Add_int
import X86.Helpers.Std.Bits.Is_Zero
import X86.Helpers.Std.Bits.Subtract_int
import X86.Helpers.Std.Bits.Zero_Extend
import X86.Helpers.Std.Integer.Positive_Divide
import X86.Helpers.Std.Integer.Power2
import X86.Helpers.Write_RCX
import X86.Helpers.Write_RDI
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86

variable {σ : Type}

variable
  [X86.Get_CPUID_Value.Binding σ]
  [X86.Helpers.Get_Repeat_String_Stride.Binding σ]
  [X86.Helpers.Physical_Mem_Write.Binding σ]
  [X86.Helpers.Translate_Linear_To_Physical.Semantics σ]
  [X86.Helpers.Unimplemented_Feature.Binding σ]
  [X86.Config.Value.Feature_4G_Limit_Treated_As_Flat_Segment]
  [X86.Accelerate (X86.Helpers.Is_64Bit_Code_Segment.source (σ := σ))]
  [∀ {size : Int}, X86.Accelerate (X86.Helpers.Logical_Mem_Write.source (σ := σ) (size := size))]

def Instructions.Operations.STORE_STRING
    (address_size : Int) (operand_size : Int) (_context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  Runtime.assert (address_size == 16 || address_size == 32 || address_size == 64)
  Runtime.assert (operand_size == 8 || operand_size == 16 || operand_size == 32 || operand_size == 64)

  let data : Bits operand_size := Runtime.BitSlice.get (← RAX) 0 operand_size

  let effective_segment : Segment ← do
    if (← In_64Bit_Mode) then
      Null_Segment (← get).ES
    else
      pure (← get).ES
  let effective_address : Bits 64 ← Std.Bits.Zero_Extend (source_size := address_size) (Runtime.BitSlice.get (← RDI) 0 address_size) 64
  Logical_Mem_Write (size := operand_size) effective_segment effective_address data Memory_Alignment_Type.Normal_Alignment false false Memory_Type.Memory_Type_Unknown false

  let size_in_bytes : Int ← Std.Integer.Positive_Divide operand_size 8
  let address_increment : Int ← do
    if (← RFLAGS.DF) == 0b0 then
      pure size_in_bytes
    else
      pure (- size_in_bytes)
  Write_RDI (size := address_size) (← Std.Bits.Add_int (n := address_size) (Runtime.BitSlice.get (← RDI) 0 address_size) address_increment)

def Instructions.REP_STOSB_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 8

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSB_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 8

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_3
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_4
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_5
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSQ_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 64

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_3
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_4
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_5
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSD_2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSQ_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 64

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.REP_STOSW_2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  let count : Int := Unsigned (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))
  if (count == 0) then
    modify ({ · with Repeat_String_Operation := false })
  else
    let stride : Int ← Get_Repeat_String_Stride operand_size count
    for _i in intRange (0 : Int) (stride - 1) do
      Instructions.Operations.STORE_STRING address_size operand_size context
      Write_RCX (size := address_size) (← Std.Bits.Subtract_int (n := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size))) 1)
  Repeat_String_Operation.assign (not (← Std.Bits.Is_Zero (size := address_size) (← (do Runtime.assert (address_size ≤ 64); Runtime.assert (0 ≤ address_size); pure (Runtime.BitSlice.get (← RCX) 0 address_size)))))

def Instructions.STOSB
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 8

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSD_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSQ
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 64

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b0) then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSW_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSW_2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSD_1
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSD_2
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 32

  if (not (not context.rex2_prefix_present)) then
    liftM (Report_Invalid_Opcode)

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rex_w == 0b1) then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

def Instructions.STOSW_0
    (ip : Bits 64) (context : Instruction_Context) :
    Runtime.SpecM Exception (State σ) Unit := do
  let address_size : Int := context.address_size

  let operand_size : Int := 16

  if context.lock_prefix_present then
    liftM (Report_Invalid_Opcode)

  if context.osz_prefix_present then
    liftM (Report_Invalid_Opcode)

  if (context.rep_prefix != 0) then
    liftM (Report_Invalid_Opcode)

  modify ({ · with Next_IP := ip })

  Instructions.Operations.STORE_STRING address_size operand_size context

end X86
