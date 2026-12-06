-- Generated from data/instruction/CWD-CDQ-CQO.xml; do not edit.
import X86.Syntax.Operands
import X86.Syntax.Registers
import X86.Syntax.FormIds

namespace X86.Syntax

inductive Forms.CWD where
  | CDQ
  | CQO
  | CWD
  deriving Repr, BEq, Inhabited

def Forms.CWD.xedForm : Forms.CWD → XedForm
  | .CDQ => .CDQ
  | .CQO => .CQO
  | .CWD => .CWD

def Forms.CWD.encodingFits : Forms.CWD → Bool
  | .CDQ  => true
  | .CQO  => true
  | .CWD  => true

end X86.Syntax
