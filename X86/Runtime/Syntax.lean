import X86.Runtime.Bits
import X86.Runtime.Integer

namespace X86.Runtime.Syntax

-- Intel's plain Boolean operators evaluate both operands, unlike Lean's &&/||.
-- One notation uses Lean's standard classes for both Boolean and bitvector operands.
scoped instance : AndOp Bool := ⟨strictAnd⟩
scoped instance : OrOp Bool := ⟨strictOr⟩
scoped infixl:35 " and " => HAnd.hAnd
scoped infixl:30 " or " => HOr.hOr
scoped infixl:32 " xor " => HXor.hXor

-- Backtrack the whole range so ordinary for binders keep their Lean grammar.
-- No space before '..': spaced dots overlap Lean's argument ellipsis syntax.
scoped syntax:50 (name := rangeMembership)
  term:51 atomic(" in " "{" term noWs ".." term "}") : term
scoped macro_rules (kind := rangeMembership)
  | `($value in {$lo..$hi}) => `(X86.Runtime.inRange $value $lo $hi)

-- Intel's bitslice notation: `x[…]` is the slice, `require x[…]` checks its requirement first.
-- Keep its scope explicit: ordinary Lean indexing still has its usual meaning. `x[hi:lo]` takes
-- priority over Lean's subarray `xs[i:j]` here; write a subarray as `xs.toSubarray i j`.
scoped syntax:max (name := sliceInclusiveSyntax) (priority := high)
  term:max noWs "[" term ":" term "]" : term
scoped syntax:max (name := sliceLowSyntax)
  term:max noWs "[" term " +: " term "]" : term
scoped syntax:max (name := sliceHighSyntax)
  term:max noWs "[" term " -: " term "]" : term
scoped syntax:max (name := sliceElementSyntax)
  term:max noWs "[" term " *: " term "]" : term
-- `require` takes the whole slice term, so that the slice parses as above.
scoped syntax:max (name := requireSliceSyntax) "require " term:max : term

scoped macro_rules (kind := sliceInclusiveSyntax)
  | `($x[$hi : $lo]) => `(X86.Runtime.sliceInclusive $x $hi $lo)
scoped macro_rules (kind := sliceLowSyntax)
  | `($x[$lo +: $width]) => `(X86.Runtime.BitSlice.get $x $lo $width)
scoped macro_rules (kind := sliceHighSyntax)
  | `($x[$hi -: $width]) => `(X86.Runtime.sliceHigh $x $hi $width)
scoped macro_rules (kind := sliceElementSyntax)
  | `($x[$index *: $width]) => `(X86.Runtime.sliceElement $x $width $index)

scoped macro_rules (kind := requireSliceSyntax)
  | `(require $x[$hi : $lo]) => `(X86.Runtime.requireSliceInclusive $x $hi $lo)
  | `(require $x[$lo +: $width]) => `(X86.Runtime.requireSliceLow $x $lo $width)
  | `(require $x[$hi -: $width]) => `(X86.Runtime.requireSliceHigh $x $hi $width)
  | `(require $x[$index *: $width]) => `(X86.Runtime.requireSliceElement $x $width $index)
  | `(require $x) => Lean.Macro.throwErrorAt x "`require` expects an Intel bitslice `x[…]`"

end X86.Runtime.Syntax
