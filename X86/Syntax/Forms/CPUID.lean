-- Generated from data/instruction/CPUID.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.CPUID where
  | CPUID
  deriving Repr, BEq, Inhabited

def Forms.CPUID.xedForm : Forms.CPUID → XedForm
  | .CPUID => .CPUID

def Forms.CPUID.encodingFits : Forms.CPUID → Bool
  | .CPUID  => true

end X86.Syntax
