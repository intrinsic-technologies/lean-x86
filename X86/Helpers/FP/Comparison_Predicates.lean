-- Generated from data/definitions.xml.gz; do not edit.
-- [Intel SDM](https://intel.github.io/SDM/sdm.html?helper=FP%3A%3AComparison_Predicates)
import X86.Runtime

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

namespace X86.Helpers

def EQ_OQ : Bits 5 := 0b00000

def LT_OS : Bits 5 := 0b00001

def LE_OS : Bits 5 := 0b00010

def UNORD_Q : Bits 5 := 0b00011

def NEQ_UQ : Bits 5 := 0b00100

def NLT_US : Bits 5 := 0b00101

def NLE_US : Bits 5 := 0b00110

def ORD_Q : Bits 5 := 0b00111

def EQ_UQ : Bits 5 := 0b01000

def NGE_US : Bits 5 := 0b01001

def NGT_US : Bits 5 := 0b01010

def FALSE_OQ : Bits 5 := 0b01011

def NEQ_OQ : Bits 5 := 0b01100

def GE_OS : Bits 5 := 0b01101

def GT_OS : Bits 5 := 0b01110

def TRUE_UQ : Bits 5 := 0b01111

def EQ_OS : Bits 5 := 0b10000

def LT_OQ : Bits 5 := 0b10001

def LE_OQ : Bits 5 := 0b10010

def UNORD_S : Bits 5 := 0b10011

def NEQ_US : Bits 5 := 0b10100

def NLT_UQ : Bits 5 := 0b10101

def NLE_UQ : Bits 5 := 0b10110

def ORD_S : Bits 5 := 0b10111

def EQ_US : Bits 5 := 0b11000

def NGE_UQ : Bits 5 := 0b11001

def NGT_UQ : Bits 5 := 0b11010

def FALSE_OS : Bits 5 := 0b11011

def NEQ_OS : Bits 5 := 0b11100

def GE_OQ : Bits 5 := 0b11101

def GT_OQ : Bits 5 := 0b11110

def TRUE_US : Bits 5 := 0b11111

end X86.Helpers
