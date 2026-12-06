import X86.Runtime.Control

namespace X86.Runtime

abbrev Bits (size : Int) := BitVec size.toNat
abbrev Bit := Bits 1

abbrev Unsigned {size : Nat} (x : BitVec size) : Int := x.toNat
abbrev Signed {size : Nat} (x : BitVec size) : Int := x.toInt

/-!
## Bitslices

Each slice form has a requirement on its bounds (SDM ISA_LRM, "Indexing and bitslice
expressions"), which `BitSlice.valid*` states with the corrections of intel/SDM#101 (`-:`
reaches bit 0; `*:` needs `j > 0` and its bits within `B`). Breaking one fails the specification (`Error.assertionFailed`). An integer has no
`n`, so only the requirements that do not mention `n` apply. Generated code uses the pure forms
(`BitSlice.get`, `sliceInclusive`, `sliceHigh`, `sliceElement`) where the requirement holds by
type, and the `require` forms, which check it at run time, elsewhere.
-/

/-- The class of values that Intel's slices apply to: the bits a slice selects, and the size `n`
of a `Bits(n)` value. -/
class BitSlice (α : Type) where
  get : α → (lo width : Int) → Bits width
  /-- `n` for `Bits(n)`; `none` for an integer, which has no size. -/
  size : α → Option Int

/-- An integer slice selects bits of its two's complement representation. -/
instance : BitSlice Int where
  get x lo width := BitVec.ofInt width.toNat (x / 2 ^ lo.toNat)
  size _ := none

instance {n : Nat} : BitSlice (BitVec n) where
  get x lo width := BitVec.extractLsb' lo.toNat width.toNat x
  size _ := some n

namespace BitSlice

/-- The requirement of `x[lo +: width]`, the manual's `x[i +: j]` (and of `x[i]`, which is
`x[i +: 1]`). -/
@[inline] def validLow {α : Type} [BitSlice α] (x : α) (lo width : Int) : Bool :=
  0 ≤ lo && 0 ≤ width && (size x).all fun n => lo ≤ n - 1 && width ≤ n - lo

/-- The requirement of `x[hi : lo]`, the manual's `x[i : j]`. -/
@[inline] def validInclusive {α : Type} [BitSlice α] (x : α) (hi lo : Int) : Bool :=
  0 ≤ lo && lo ≤ hi + 1 && (size x).all fun n => hi ≤ n - 1

/-- The requirement of `x[hi -: width]`, the manual's `x[i -: j]`, with `j ≤ i + 1` for the
manual's `j ≤ i`, which excludes bit 0 (intel/SDM#101). -/
@[inline] def validHigh {α : Type} [BitSlice α] (x : α) (hi width : Int) : Bool :=
  0 ≤ hi && 0 ≤ width && width ≤ hi + 1 && (size x).all fun n => hi ≤ n - 1

/-- The requirement of `x[index *: width]`, the manual's `x[i *: j]`, taking the width before
the index as the element operations do. -/
@[inline] def validElement {α : Type} [BitSlice α] (x : α) (width index : Int) : Bool :=
  0 < width && 0 ≤ index && (size x).all fun n => n % width == 0 && index * width + width ≤ n

end BitSlice

/-- `x[hi : lo]`. -/
@[simp, inline] def sliceInclusive {α : Type} [BitSlice α] (x : α) (hi lo : Int) :
    Bits (hi - lo + 1) :=
  BitSlice.get x lo (hi - lo + 1)

/-- `x[hi -: width]`. -/
@[simp, inline] def sliceHigh {α : Type} [BitSlice α] (x : α) (hi width : Int) : Bits width :=
  BitSlice.get x (hi - width + 1) width

/-- `x[index *: width]`. -/
@[simp, inline] def sliceElement {α : Type} [BitSlice α] (x : α) (width index : Int) :
    Bits width :=
  BitSlice.get x (index * width) width

/-- `x[lo +: width]`, checking its requirement at run time. -/
@[inline] def requireSliceLow {α : Type} [BitSlice α] {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] (x : α) (lo width : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validLow x lo width)
  return BitSlice.get x lo width

/-- `x[hi : lo]`, checking its requirement at run time. -/
@[inline] def requireSliceInclusive {α : Type} [BitSlice α] {exception : Type}
    [Monad m] [MonadExcept (Error exception) m] (x : α) (hi lo : Int) :
    m (Bits (hi - lo + 1)) := do
  X86.Runtime.assert (BitSlice.validInclusive x hi lo)
  return sliceInclusive x hi lo

/-- `x[hi -: width]`, checking its requirement at run time. -/
@[inline] def requireSliceHigh {α : Type} [BitSlice α] {exception : Type}
    [Monad m] [MonadExcept (Error exception) m] (x : α) (hi width : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validHigh x hi width)
  return sliceHigh x hi width

/-- `x[index *: width]`, checking its requirement at run time. Intel evaluates an element's width
before its index. -/
@[inline] def requireSliceElement {α : Type} [BitSlice α] {exception : Type}
    [Monad m] [MonadExcept (Error exception) m] (x : α) (width index : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validElement x width index)
  return sliceElement x width index

/-- Replaces the `width` bits of `x` from bit `lo` on by `value`, dropping those at or above
`size`. Writing no bits returns `x` without computing `2 ^ lo`. -/
def setSlice {size : Nat} (x : BitVec size) (lo width : Nat)
    (value : BitVec width) : BitVec size :=
  if width = 0 then x
  else
    BitVec.ofNat size
      (x.toNat >>> (lo + width) <<< (lo + width) ||| x.toNat % 2 ^ lo ||| value.toNat <<< lo)

def zeroBits {exception : Type} [Monad m] [MonadExcept (Error exception) m] (size : Int) : m (Bits size) := do
  X86.Runtime.assert (0 ≤ size)
  return 0

def shiftLeftLogical {exception : Type} [Monad m] [MonadExcept (Error exception) m] {size : Nat} (x : BitVec size) (amount : Int) :
    m (BitVec size) := do
  X86.Runtime.assert (0 ≤ amount)
  return if amount ≥ size then 0 else x <<< amount.toNat

def shiftRightLogical {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Nat} (x : BitVec size) (amount : Int) : m (BitVec size) := do
  X86.Runtime.assert (0 ≤ amount)
  return if amount ≥ size then 0 else x >>> amount.toNat

-- The restricted builtin follows isa-tools' signed shift primitive. Negative
-- counts fail; sign filling also requires the count to be within the width.
def shiftRightArithmetic {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Nat} (x : BitVec size) (amount : Int) : m (BitVec size) := do
  if size == 0 || amount == 0 then return x
  X86.Runtime.assert (0 ≤ amount && (!x.msb || amount ≤ size))
  return x.sshiftRight amount.toNat

def Zero_Extend {exception : Type} [Monad m] [MonadExcept (Error exception) m] {sourceSize : Nat}
    (x : BitVec sourceSize) (targetSize : Int) : m (Bits targetSize) := do
  X86.Runtime.assert (sourceSize ≤ targetSize)
  return BitVec.ofNat targetSize.toNat x.toNat

def Sign_Extend {exception : Type} [Monad m] [MonadExcept (Error exception) m] {sourceSize : Nat}
    (x : BitVec sourceSize) (targetSize : Int) : m (Bits targetSize) := do
  X86.Runtime.assert (0 < sourceSize && sourceSize ≤ targetSize)
  return BitVec.ofInt targetSize.toNat x.toInt

def From_Integer {exception : Type} [Monad m] [MonadExcept (Error exception) m] (value size : Int) : m (Bits size) := do
  X86.Runtime.assert (0 ≤ size)
  return BitVec.ofInt size.toNat value

def All_Ones {exception : Type} [Monad m] [MonadExcept (Error exception) m] (size : Int) : m (Bits size) := do
  X86.Runtime.assert (0 ≤ size)
  return BitVec.allOnes size.toNat

/-- `left ++ right`. Generated code checks `n ≥ 0` wherever a `Bits(n)` value is made or passed
in, so concatenation has no requirement. -/
@[inline] def concatBits {leftSize rightSize : Int} (left : Bits leftSize)
    (right : Bits rightSize) : Bits (leftSize + rightSize) :=
  BitVec.ofNat (leftSize + rightSize).toNat ((left.toNat <<< rightSize.toNat) + right.toNat)

/-- The primitive Std::Bits::Repeat concatenates count copies, including zero copies. -/
def repeatBits {exception : Type} [Monad m] [MonadExcept (Error exception) m] {size : Int}
    (value : Bits size) (count : Int) : m (Bits (size * count)) :=
  if valid : 0 ≤ size ∧ 0 ≤ count then
    pure ((value.replicate count.toNat).cast (Int.toNat_mul valid.1 valid.2).symm)
  else
    throw .assertionFailed

/-- The assignment `x[lo +: width] := value`. -/
@[inline] def assignSlice {size : Nat} (original : BitVec size) (lo width : Int)
    (value : Bits width) : BitVec size :=
  setSlice original lo.toNat width.toNat value

/-- The assignment `x[lo +: width] := value`, checking the slice's requirement at run time. -/
@[inline] def requireAssignSliceLow {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Nat} (original : BitVec size) (lo width : Int) (value : Bits width) :
    m (BitVec size) := do
  X86.Runtime.assert (BitSlice.validLow original lo width)
  return assignSlice original lo width value

/-- The assignment `x[hi : lo] := value`, checking the slice's requirement at run time. -/
@[inline] def requireAssignSliceInclusive {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Nat} (original : BitVec size) (hi lo : Int)
    (value : Bits (hi - lo + 1)) : m (BitVec size) := do
  X86.Runtime.assert (BitSlice.validInclusive original hi lo)
  return assignSlice original lo (hi - lo + 1) value

/-- The assignment `x[hi -: width] := value`, checking the slice's requirement at run time. -/
@[inline] def requireAssignSliceHigh {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Nat} (original : BitVec size) (hi width : Int)
    (value : Bits width) : m (BitVec size) := do
  X86.Runtime.assert (BitSlice.validHigh original hi width)
  return assignSlice original (hi - width + 1) width value

/-- The assignment `x[index *: width] := value`, checking the slice's requirement at run time. -/
@[inline] def requireAssignSliceElement {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Nat} (original : BitVec size) (width index : Int)
    (value : Bits width) : m (BitVec size) := do
  X86.Runtime.assert (BitSlice.validElement original width index)
  return assignSlice original (index * width) width value

end X86.Runtime
