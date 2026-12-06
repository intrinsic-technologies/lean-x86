-- Generated from data/instruction/PUSH.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.PUSH where
  | PUSH_FS
  | PUSH_GPRv_50 (reg0 : Registers.GPRv)
  | PUSH_GPRv_FFr6 (reg0 : Registers.GPRv)
  | PUSH_GS
  | PUSH_IMMb (imm0 : Immediate)
  | PUSH_IMMz (imm0 : Immediate)
  | PUSH_MEMv (mem0 : MemoryOperand)
  deriving Repr, BEq, Inhabited

def Forms.PUSH.xedForm : Forms.PUSH → XedForm
  | .PUSH_FS => .PUSH_FS
  | .PUSH_GPRv_50 _ => .PUSH_GPRv_50
  | .PUSH_GPRv_FFr6 _ => .PUSH_GPRv_FFr6
  | .PUSH_GS => .PUSH_GS
  | .PUSH_IMMb _ => .PUSH_IMMb
  | .PUSH_IMMz _ => .PUSH_IMMz
  | .PUSH_MEMv _ => .PUSH_MEMv

def Forms.PUSH.encodingFits : Forms.PUSH → Bool
  | .PUSH_FS  => true
  | .PUSH_GPRv_50 _ => true
  | .PUSH_GPRv_FFr6 _ => true
  | .PUSH_GS  => true
  | .PUSH_IMMb imm0 => imm0.encodingFits
  | .PUSH_IMMz imm0 => imm0.encodingFits
  | .PUSH_MEMv mem0 => mem0.encodingFits

end X86.Syntax
