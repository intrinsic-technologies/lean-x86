import X86.Runtime.Bits

namespace X86.Runtime

/--
Reading a local before its source initializer runs is a runtime error,
not an architectural exception or an unspecified-bit choice.
-/
def readInitialized {exception α : Type} [Monad m] [MonadExcept (Error exception) m]
    (value : Option α) : m α :=
  match value with
  | some value => pure value
  | none => throw .uninitializedRead

/--
Store bits with an initialization mask; some or all bits can remain unwritten.
Each set mask bit marks an unwritten payload bit. Reads of unwritten bits fail.
A fully written value has a zero mask, which is a small number at every width.
-/
structure InitializedBits (size : Int) where
  private payload : Bits size
  private unwritten : Bits size
  deriving Repr, DecidableEq

namespace InitializedBits

def empty (size : Int) : InitializedBits size := ⟨0, BitVec.allOnes size.toNat⟩

/-- The default has no bits written, as `empty`. A derived default would be a fully written zero. -/
instance {size : Int} : Inhabited (InitializedBits size) := ⟨empty size⟩

def ofValue {size : Int} (value : Bits size) : InitializedBits size := ⟨value, 0⟩

/-- The slice `[lo +: width]` of `value`; fails if any of its bits is unwritten. It does not
check the slice's requirement; `requireReadSlice*` does. -/
@[inline] def readSlice {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Int} (value : InitializedBits size) (lo width : Int) : m (Bits width) :=
  if BitSlice.get value.unwritten lo width == 0 then pure (BitSlice.get value.payload lo width)
  else throw .uninitializedRead

/-- All of `value`; fails if any bit is unwritten. -/
@[inline] def read {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Int} (value : InitializedBits size) : m (Bits size) := do
  X86.Runtime.assert (0 ≤ size)
  if value.unwritten == 0 then pure value.payload else throw .uninitializedRead

/-- `readSlice` of `[lo +: width]`, checking the slice's requirement at run time. -/
@[inline] def requireReadSliceLow {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Int} (value : InitializedBits size) (lo width : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validLow value.payload lo width)
  value.readSlice lo width

/-- `readSlice` of `[hi : lo]`, checking the slice's requirement at run time. -/
@[inline] def requireReadSliceInclusive {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (value : InitializedBits size) (hi lo : Int) :
    m (Bits (hi - lo + 1)) := do
  X86.Runtime.assert (BitSlice.validInclusive value.payload hi lo)
  value.readSlice lo (hi - lo + 1)

/-- `readSlice` of `[hi -: width]`, checking the slice's requirement at run time. -/
@[inline] def requireReadSliceHigh {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (value : InitializedBits size)
    (hi width : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validHigh value.payload hi width)
  value.readSlice (hi - width + 1) width

/-- `readSlice` of `[index *: width]`, checking the slice's requirement at run time. -/
@[inline] def requireReadSliceElement {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (value : InitializedBits size)
    (width index : Int) : m (Bits width) := do
  X86.Runtime.assert (BitSlice.validElement value.payload width index)
  value.readSlice (index * width) width

/-- The assignment `[lo +: width] := value`, which marks those bits written. -/
@[inline] def writeSlice {size : Int} (original : InitializedBits size) (lo width : Int)
    (value : Bits width) : InitializedBits size :=
  ⟨assignSlice original.payload lo width value,
    assignSlice original.unwritten lo width 0⟩

/-- `writeSlice` of `[lo +: width]`, checking the slice's requirement at run time. -/
@[inline] def requireWriteSliceLow {exception : Type} [Monad m] [MonadExcept (Error exception) m]
    {size : Int} (original : InitializedBits size) (lo width : Int) (value : Bits width) :
    m (InitializedBits size) := do
  X86.Runtime.assert (BitSlice.validLow original.payload lo width)
  return original.writeSlice lo width value

/-- `writeSlice` of `[hi : lo]`, checking the slice's requirement at run time. -/
@[inline] def requireWriteSliceInclusive {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (original : InitializedBits size)
    (hi lo : Int) (value : Bits (hi - lo + 1)) : m (InitializedBits size) := do
  X86.Runtime.assert (BitSlice.validInclusive original.payload hi lo)
  return original.writeSlice lo (hi - lo + 1) value

/-- `writeSlice` of `[hi -: width]`, checking the slice's requirement at run time. -/
@[inline] def requireWriteSliceHigh {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (original : InitializedBits size)
    (hi width : Int) (value : Bits width) : m (InitializedBits size) := do
  X86.Runtime.assert (BitSlice.validHigh original.payload hi width)
  return original.writeSlice (hi - width + 1) width value

/-- `writeSlice` of `[index *: width]`, checking the slice's requirement at run time. -/
@[inline] def requireWriteSliceElement {exception : Type} [Monad m]
    [MonadExcept (Error exception) m] {size : Int} (original : InitializedBits size)
    (width index : Int) (value : Bits width) : m (InitializedBits size) := do
  X86.Runtime.assert (BitSlice.validElement original.payload width index)
  return original.writeSlice (index * width) width value

end InitializedBits
end X86.Runtime
