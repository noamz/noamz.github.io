--- STLC and principal type inference

-- Exercise 1a
{-
e1 :: ??
e2 :: ??
e3 :: ??
e4 :: ??
e5 :: ??
e6 :: ??
-}


-- Exercise 1b
fn1 :: a -> b -> (a -> b -> c) -> c
fn1 = undefined
fn2 :: a -> b -> (a -> b -> c) -> (a,b,c)
fn2 = undefined
fn3 :: ([a] -> b) -> a -> b
fn3 = undefined
fn4 :: ((a -> a) -> b) -> b
fn4 = undefined

-- Exercise 1c (optional)
{-
mysterylam = ??
-}


-- Exercise 1d (optional)
mysteryfn = undefined

--- Bidirectional typing

data Ty = TV Int | Fn Ty Ty
    deriving (Show,Eq)

data Expr = V Int | A Expr Expr | L Int Expr | Ann Expr Ty
    deriving (Show,Eq)

bcomp = L 0 $ L 1 $ L 2 $ A (V 0) (A (V 1) (V 2))

oneid = A (Ann (L 0 $ L 1 $ A (V 0) (V 1)) (Fn (Fn (TV 0) (TV 0)) (Fn (TV 0) (TV 0)))) (L 0 $ V 0)

type TyCxt = [(Int,Ty)]

check :: TyCxt -> Expr -> Ty -> Bool
synth :: TyCxt -> Expr -> Maybe Ty

-- Exercise 2 (optional)
check = undefined
synth = undefined

--- Programming in untyped lambda calculus

-- Encodings of booleans and natural numbers from class
{-
true = \x.\y.x
false = \x.\y.y
not = \b.\x.\y.b y x
and = \b.\c.b c false
zero = \f.\x.x
one = \f.\x.f x
two = \f.\x.f (f x)
three = \f.\x.f (f (f x))
succ = \n.\f.\x.f (n f x)
add = \m.\n.m succ n
mult = \m.\n.m (add n) 0
isZero = \n.n (\b.false) true
-}

-- Exercise 3a
{-
isEven = <your definition here>
-}

-- Exercise 3b
{-
exp = <your definition here>
-}

-- Encodings of pairing and projections
{-
pair = \x.\y.\f.f x y
fst = \p.p (\x.\y.x)
snd = \p.p (\x.\y.y)
-}

-- Exercise 3c
{-
swap = <your definition here>
-}

-- Exercise 3d
{-
swapIf = <your definition here>
-}

-- Exercise 3e (optional)
{-
fib = <your definition here>
-}

-- Exercise 3f (optional)
{-
pred = <your definition here>
-}

-- Exercise 3g (optional)
{-
eqNat = <your definition here>
-}

-- Curry's and Turing's fixed point operators
{-
Y = \x.(\y.x(y y))(\y.x (y y))
Theta = (\x.\y.y (x x y)) (\x.\y.y (x x y))
-}

-- Exercise 3h (optional)
{-
collatz = <your definition here>
-}

