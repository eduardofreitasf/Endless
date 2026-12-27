{- |
Module      : Endless.Data.Nat
Description : Natural numbers as a datatype with base functor Either () a
Copyright   : (c) 2026 Eduardo Freitas Fernandes
License     : MIT
Maintainer  : eduardof.fernandes05@gmail.com
Stability   : experimental

This module provides combinators for working with the natural numbers
('Natural'), viewed through their base functor 'Either () a'. The zero case
corresponds to the left injection and the successor case to the right
injection, enabling a total, point-free, recursion-scheme style of programming.
-}
module Endless.Data.Nat where

import Endless.Algebra (
  add,
  i1,
  i2,
  mul,
  one,
  p1,
  p2,
  zero,
  (-|-),
  (/\),
  (\/),
 )
import Numeric.Natural (Natural)

-- Datatype definition -------------------------------------------------------------

-- The natural numbers are represented by Haskell's arbitrary-precision 'Natural' type.
-- The base functor is 'Either () a', where 'Left ()' represents zero
-- and 'Right n' represents the predecessor of a successor.

{- | The constructor of the base functor for natural numbers,
mapping 'Either () Natural' to 'Natural' by sending zero to @0@ and
a predecessor @n@ to @succ n@.
-}
inNat :: Either () Natural -> Natural
inNat = zero \/ succ

{- | The destructor of the base functor for natural numbers,
mapping a 'Natural' value to 'Either () Natural' by sending @0@ to 'Left ()'
and a positive @n@ to @Right (n - 1)@. Total on 'Natural'.
-}
outNat :: Natural -> Either () Natural
outNat 0 = i1 ()
outNat n = i2 (n - 1)

-- | The base functor algebra for natural numbers over the shape 'Either () a'.
baseNat :: p -> (a -> b) -> Either () a -> Either () b
baseNat _ f = id -|- f

-- Ana + Cata + Hylo ---------------------------------------------------------------

{- | The recursive step for the natural number shape, expressed as a map
over the base functor 'Either () a'.
-}
recNat :: (a -> b) -> Either () a -> Either () b
recNat f = baseNat id f

{- | The catamorphism for natural numbers, folding a 'Natural' value
through its base functor by applying an algebra @g :: Either () b -> b@.
-}
cataNat :: (Either () b -> b) -> Natural -> b
cataNat g = g . recNat (cataNat g) . outNat

{- | The anamorphism for natural numbers, unfolding a seed value
into a 'Natural' via a coalgebra @g :: a -> Either () a@.
-}
anaNat :: (a -> Either () a) -> a -> Natural
anaNat g = inNat . recNat (anaNat g) . g

{- | The hylomorphism for natural numbers, combining an anamorphism
and a catamorphism into a single deforested pass without materialising
the intermediate 'Natural'.
-}
hyloNat :: (Either () a -> a) -> (b -> Either () b) -> b -> a
hyloNat f g = f . recNat (hyloNat f g) . g

-- Others --------------------------------------------------------------------------

{- | Applies a function @b@ exactly @n@ times to an initial value @i@.
Equivalent to iterating a function a fixed number of times.
-}
for :: (b -> b) -> b -> Natural -> b
for b i = cataNat (const i \/ b)

-- | Adds @a@ to a natural number @n@ by iterating 'succ' @n@ times.
addition :: (Enum b) => b -> Natural -> b
addition a = cataNat (const a \/ succ)

-- | Multiplies @a@ by a natural number @n@ by iterating addition @n@ times.
multiplication :: Natural -> Natural -> Natural
multiplication a = cataNat (zero \/ (a +))

-- | Raises @a@ to the power of a natural number @n@ by iterating multiplication @n@ times.
exp :: Natural -> Natural -> Natural
exp a = cataNat (one \/ (a *))

{- | Computes the square of a natural number using a catamorphism that
simultaneously tracks the accumulated square and the current step value.
-}
squareOf :: Natural -> Natural
squareOf = p1 . cataNat ((zero \/ add) /\ (one \/ ((2 +) . p2)))

{- | Computes the factorial of a natural number using a catamorphism that
simultaneously tracks the accumulated product and the current counter.
-}
facNat :: Natural -> Natural
facNat = p1 . cataNat ((one \/ mul) /\ (one \/ (succ . p2)))

{- | Integer division on natural numbers. Divides the first argument by the
second by counting how many times the divisor fits into the dividend.

Precondition: the divisor must be strictly positive (@b > 0@).
-}
idiv :: Natural -> Natural -> Natural
idiv = flip aux
 where
  aux x = anaNat (divide x)
  divide b a
    | a < b = i1 ()
    | otherwise = i2 (a - b)

{- | Bubble sort. Sorts a list by repeatedly applying a single bubble pass
@n@ times, where @n@ is the length of the list.
-}
bubbleSort :: (Ord a) => [a] -> [a]
bubbleSort xs = for bubble xs (fromIntegral (length xs))
 where
  bubble (h : y : t)
    | h > y = y : bubble (h : t)
    | otherwise = h : bubble (y : t)
  bubble x = x

{- | Computes the @n@-th Fibonacci number using a catamorphism that
simultaneously tracks two consecutive Fibonacci values.
-}
fibNat :: Natural -> Natural
fibNat = p2 . cataNat ((one \/ add) /\ (one \/ p1))

{- | Replicates the application of a function @f@ exactly @n@ times,
returning the composition of @f@ with itself @n@ times.
-}
replicate :: (a -> a) -> Natural -> a -> a
replicate f = cataNat (const id \/ (f .))
