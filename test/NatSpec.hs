{-# LANGUAGE ScopedTypeVariables #-}

module NatSpec (tests) where

import Data.List (sort)
import Endless.Algebra
import Endless.Data.Nat
import Numeric.Natural (Natural)
import Test.Tasty
import Test.Tasty.HUnit
import Test.Tasty.QuickCheck
import Prelude hiding (exp, replicate)

toNat :: NonNegative Integer -> Natural
toNat (NonNegative n) = fromIntegral n

tests :: TestTree
tests =
  testGroup
    "Nat Module Tests"
    [ testGroup
        "Base Functor & Isomorphisms"
        [ testCase "inNat Left (zero)" $
            inNat (Left ()) @?= 0
        , testCase "inNat Right (successor)" $
            inNat (Right 4) @?= 5
        , testCase "outNat zero" $
            outNat 0 @?= Left ()
        , testCase "outNat successor" $
            outNat 5 @?= Right 4
        , testProperty "inNat . outNat == id" $ \nn ->
            let n = toNat nn
             in inNat (outNat n) == n
        , testProperty "outNat . inNat == id (Right branch)" $ \nn ->
            let n = toNat nn
             in outNat (inNat (Right n)) == Right n
        ]
    , testGroup
        "Recursion Schemes (Ana, Cata, Hylo)"
        [ testProperty "cataNat with successor algebra recovers the value" $ \nn ->
            let n = toNat nn
             in cataNat (zero \/ succ) n == n
        , testProperty "anaNat outNat == id" $ \nn ->
            let n = toNat nn
             in anaNat outNat n == n
        , testProperty "hyloNat identity" $ \nn ->
            let n = toNat nn
             in hyloNat (zero \/ succ) outNat n == n
        ]
    , testGroup
        "for"
        [ testCase "for applies function n times" $
            for (+ 1) (0 :: Int) 5 @?= 5
        , testCase "for zero iterations returns initial value" $
            for (+ 1) (42 :: Int) 0 @?= 42
        , testProperty "for (+1) 0 n == n" $ \nn ->
            let n = toNat nn
             in for (+ 1) (0 :: Natural) n == n
        ]
    , testGroup
        "addition"
        [ testCase "addition 3 4 == 7" $
            addition (3 :: Natural) 4 @?= 7
        , testCase "addition 0 n == n" $
            addition (0 :: Natural) 10 @?= 10
        , testProperty "addition a n == a + n" $ \na nn ->
            let a = toNat na
                n = toNat nn
             in addition a n == a + n
        ]
    , testGroup
        "multiplication"
        [ testCase "multiplication 3 4 == 12" $
            multiplication 3 4 @?= 12
        , testCase "multiplication 0 n == 0" $
            multiplication 0 7 @?= 0
        , testCase "multiplication n 0 == 0" $
            multiplication 5 0 @?= 0
        , testProperty "multiplication a n == a * n" $ \na nn ->
            let a = toNat na
                n = toNat nn
             in multiplication a n == a * n
        ]
    , testGroup
        "exp"
        [ testCase "exp 2 0 == 1" $
            exp 2 0 @?= 1
        , testCase "exp 2 3 == 8" $
            exp 2 3 @?= 8
        , testCase "exp 3 4 == 81" $
            exp 3 4 @?= 81
        , testProperty "exp a n == a ^ n" $ \na nn ->
            let a = toNat na
                n = toNat nn
             in exp a n == a ^ n
        ]
    , testGroup
        "squareOf"
        [ testCase "squareOf 0 == 0" $
            squareOf 0 @?= 0
        , testCase "squareOf 1 == 1" $
            squareOf 1 @?= 1
        , testCase "squareOf 5 == 25" $
            squareOf 5 @?= 25
        , testProperty "squareOf n == n * n" $ \nn ->
            let n = toNat nn
             in squareOf n == n * n
        ]
    , testGroup
        "facNat"
        [ testCase "facNat 0 == 1" $
            facNat 0 @?= 1
        , testCase "facNat 1 == 1" $
            facNat 1 @?= 1
        , testCase "facNat 5 == 120" $
            facNat 5 @?= 120
        , testCase "facNat 10 == 3628800" $
            facNat 10 @?= 3628800
        , testCase "facNat 25 does not overflow 64-bit Int" $
            facNat 25 @?= 15511210043330985984000000
        ]
    , testGroup
        "idiv"
        [ testCase "idiv 10 2 == 5" $
            idiv 10 2 @?= 5
        , testCase "idiv 7 2 == 3 (integer division)" $
            idiv 7 2 @?= 3
        , testCase "idiv 0 5 == 0" $
            idiv 0 5 @?= 0
        , testProperty "idiv n 1 == n" $ \nn ->
            let n = toNat nn
             in idiv n 1 == n
        , testProperty "idiv (a*b) a == b" $ \(Positive (a' :: Integer)) nb ->
            let a = fromIntegral a' :: Natural
                b = toNat nb
             in idiv (a * b) a == b
        , testProperty "idiv a b == div a b (for b > 0)" $ \na (Positive (b' :: Integer)) ->
            let a = toNat na
                b = fromIntegral b' :: Natural
             in idiv a b == a `div` b
        ]
    , testGroup
        "bubbleSort"
        [ testCase "bubbleSort empty list" $
            bubbleSort ([] :: [Int]) @?= []
        , testCase "bubbleSort singleton" $
            bubbleSort [1 :: Int] @?= [1]
        , testCase "bubbleSort already sorted" $
            bubbleSort [1, 2, 3, 4 :: Int] @?= [1, 2, 3, 4]
        , testCase "bubbleSort reverse sorted" $
            bubbleSort [4, 3, 2, 1 :: Int] @?= [1, 2, 3, 4]
        , testCase "bubbleSort mixed" $
            bubbleSort [3, 1, 4, 1, 5, 9, 2, 6 :: Int] @?= [1, 1, 2, 3, 4, 5, 6, 9]
        , testProperty "bubbleSort result is sorted" $ \(xs :: [Int]) ->
            let sorted = bubbleSort xs
             in and (zipWith (<=) sorted (drop 1 sorted))
        , testProperty "bubbleSort preserves length" $ \(xs :: [Int]) ->
            length (bubbleSort xs) == length xs
        , testProperty "bubbleSort == Data.List.sort" $ \(xs :: [Int]) ->
            bubbleSort xs == sort xs
        ]
    , testGroup
        "fibNat"
        [ testCase "fibNat 0 == 1" $
            fibNat 0 @?= 1
        , testCase "fibNat 1 == 1" $
            fibNat 1 @?= 1
        , testCase "fibNat 2 == 2" $
            fibNat 2 @?= 2
        , testCase "fibNat 3 == 3" $
            fibNat 3 @?= 3
        , testCase "fibNat 6 == 13" $
            fibNat 6 @?= 13
        , testCase "fibNat 9 == 55" $
            fibNat 9 @?= 55
        , testCase "fibNat 100 does not overflow 64-bit Int" $
            fibNat 100 @?= 573147844013817084101
        , testProperty "fibNat (n+2) == fibNat (n+1) + fibNat n" $ \nn ->
            let n = toNat nn
             in fibNat (n + 2) == fibNat (n + 1) + fibNat n
        ]
    , testGroup
        "replicate"
        [ testCase "replicate 0 times is id" $
            replicate (+ 1) 0 (0 :: Int) @?= 0
        , testCase "replicate (+1) 5 0 == 5" $
            replicate (+ 1) 5 (0 :: Int) @?= 5
        , testCase "replicate (*2) 3 1 == 8" $
            replicate (* 2) 3 (1 :: Int) @?= 8
        , testProperty "replicate (+1) n x == x + n" $ \nn (x :: Int) ->
            let n = toNat nn
             in replicate (+ 1) n x == x + fromIntegral n
        ]
    ]
