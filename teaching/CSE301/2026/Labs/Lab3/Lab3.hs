--- I. Untyped lambda calculus

import Data.List

type Var = String
data LExp = V Var | A LExp LExp | L Var LExp
  deriving Show

exp1, exp2, exp3 :: LExp
exp1 = L "x" (V "x")
exp2 = L "x" (L "y" (L "z" (A (A (V "x") (V "z")) (V "y"))))
exp3 = L "a" (A (V "y") (A (V "y") (V "a")))

free :: LExp -> [Var]
free (V x)     = [x]
free (A t1 t2) = free t1 `union` free t2
free (L x t1)  = free t1 \\ [x]

-- Exercise 1a
rename :: (Var -> Var) -> LExp -> LExp
rename f e = undefined

-- Exercise 1b
swapvars :: (Var,Var) -> LExp -> LExp
swapvars = undefined

-- Exercise 1c
alphaEq :: LExp -> LExp -> Bool
alphaEq e1 e2 = undefined

instance Eq LExp where
  t1 == t2 = alphaEq t1 t2

-- Exercise 1d
subst :: (LExp,Var) -> LExp -> LExp
subst = undefined

--- II. STLC and principal type inference

-- Exercise 2a
{-
e1 :: ??
e2 :: ??
e3 :: ??
e4 :: ??
e5 :: ??
e6 :: ??
-}


-- Exercise 2b
fn1 :: a -> b -> (a -> b -> c) -> c
fn1 = undefined
fn2 :: (a -> b) -> (b -> b -> a) -> (a -> a)
fn2 = undefined
fn3 :: ([a] -> b) -> a -> b
fn3 = undefined
fn4 :: ((a -> a) -> b) -> b
fn4 = undefined

-- Exercise 2c (optional)
{-
mysterylam = ??
-}


-- Exercise 2d (optional)
mysteryfn = undefined

--- III. Bidirectional typing

data Ty = TV Int | Fn Ty Ty
    deriving (Show,Eq)

data LExp' = V' Var | A' LExp' LExp' | L' Var LExp' | Ann LExp' Ty
    deriving Show

bcomp = L' "x" (L' "y" (L' "z" (A' (V' "x") (A' (V' "y") (V' "z")))))

oneid = A' (Ann (L' "f" (L' "x" (A' (V' "f") (V' "x")))) (Fn (Fn (TV 0) (TV 0)) (Fn (TV 0) (TV 0)))) (L' "x" (V' "x"))

type TyCxt = [(Var,Ty)]

check :: TyCxt -> LExp' -> Ty -> Bool
synth :: TyCxt -> LExp' -> Maybe Ty

-- Exercise 3 (optional)
check = undefined
synth = undefined

