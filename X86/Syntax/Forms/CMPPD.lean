-- Generated from data/instruction/CMPPD.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.CMPPD where
  | CMPPD_XMMpd_MEMpd_IMMb (reg0 : Registers.XMM) (mem0 : MemoryOperand) (imm0 : Immediate)
  | CMPPD_XMMpd_XMMpd_IMMb (reg0 : Registers.XMM) (reg1 : Registers.XMM) (imm0 : Immediate)
  deriving Repr, BEq, Inhabited

def Forms.CMPPD.xedForm : Forms.CMPPD → XedForm
  | .CMPPD_XMMpd_MEMpd_IMMb _ _ _ => .CMPPD_XMMpd_MEMpd_IMMb
  | .CMPPD_XMMpd_XMMpd_IMMb _ _ _ => .CMPPD_XMMpd_XMMpd_IMMb

def Forms.CMPPD.encodingFits : Forms.CMPPD → Bool
  | .CMPPD_XMMpd_MEMpd_IMMb _ mem0 imm0 => mem0.encodingFits && imm0.encodingFits
  | .CMPPD_XMMpd_XMMpd_IMMb _ _ imm0 => imm0.encodingFits

end X86.Syntax
