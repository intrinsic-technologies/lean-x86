-- Generated; do not edit.
import X86.Runtime
import X86.Helpers.Std.Integer.Power2
import X86.State

set_option autoImplicit false

open X86.Runtime
open scoped X86.Runtime.Syntax

open X86.Helpers

namespace X86.Helpers

def Std.Integer.Exp (left right : Int) : Except (Runtime.Error Empty) (Int) := do
  if (left == 2) then
    return (← Std.Integer.Power2 right)
  else
    Runtime.assert (right ≥ 0)
    let mut result : Int := 1
    for _i in intRange (1 : Int) right do
      result := result * left
    return result

scoped infix:80 " ** " => Std.Integer.Exp

end X86.Helpers
