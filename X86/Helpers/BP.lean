-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=BP)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def BP_InstructionExecution : Bits 2 := 0b00

def BP_DataWrite : Runtime.Bit := 0b1

def BP_IOReadOrWrite : Bits 2 := 0b10

def BP_DataReadOrWrite : Bits 2 := 0b11

end X86.Helpers
