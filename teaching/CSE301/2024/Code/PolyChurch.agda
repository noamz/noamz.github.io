-- polymorphically-typed Church encodings, in Agda

bool = {a : Set} -> a -> a -> a

true false : bool
true x y = x
false x y = y

not : bool -> bool
not b x y = b y x

and : bool -> bool -> bool
and b1 b2 = b1 b2 false

or : bool -> bool -> bool
or b1 b2 = b1 true b2

nat = {a : Set} -> (a -> a) -> (a -> a)

zero one two three : nat
zero f x = x
one f x = f x
two f x = f (f x)
three f x = f (f (f x))

succ : nat -> nat
succ n f x = f (n f x)

add : nat -> nat -> nat
add m n f x = m f (n f x)

mul : nat -> nat -> nat
mul m n f x = m (n f) x

isZero : nat -> bool
isZero n = n (λ b -> false) true
