{-# OPTIONS --type-in-type #-}

-- in Agda, types are values of type Set, so we introduce a convenient synonym
Type = Set

-- we internalize the equality relation in order to be able to make statements about equality
data _≡_ {a : Type} (x : a) : a -> Type where
  refl : x ≡ x

-- typed Church encoding of the booleans (a.k.a. System F booleans)
bool = (a : Type) (x : a) (y : a) -> a

true false : bool
true  a x y = x
false a x y = y

not : bool -> bool
not b a x y = b a y x

_ : not true ≡ false
_ = refl
_ : not false ≡ true
_ = refl

and : bool -> bool -> bool
and b1 b2 =  b1 bool b2 false

_ : and true true ≡ true
_ = refl
_ : and true false ≡ false
_ = refl
_ : and false true ≡ false
_ = refl
_ : and false false ≡ false
_ = refl

-- typed Church encoding of the natural numbers (System F naturals)
nat = (a : Type) (f : a -> a) (x : a) -> a

zero one two three : nat
zero a f x = x
one a f x = f x
two a f x = f (f x)
three a f x = f (f (f x))

succ : nat -> nat
succ n a f x = f (n a f x)

_ : succ one ≡ two
_ = refl
_ : succ two ≡ three
_ = refl

-- we can convert Church-encoded natural numbers to native natural numbers and vice versa
import Data.Nat as Nat

fromℕ : Nat.ℕ -> nat
fromℕ Nat.zero    = zero
fromℕ (Nat.suc x) = succ (fromℕ x)

toℕ : nat -> Nat.ℕ
toℕ n = n Nat.ℕ Nat.suc Nat.zero  

_ : fromℕ 8 ≡ λ a f x → f (f (f (f (f (f (f (f x)))))))
_ = refl

add : nat -> nat -> nat
add m n = m nat succ n 

mul : nat -> nat -> nat
mul m n = m nat (add n) zero

_ : toℕ (mul (add (fromℕ 3) (fromℕ 4)) (fromℕ 5)) ≡ 35
_ = refl

isZero : nat -> bool
isZero n = n bool (λ b -> false) true 

isEven : nat -> bool
isEven n = n bool not true

_ : isZero (mul (fromℕ 7) zero) ≡ true
_ = refl

-- pairing

Pair : Type -> Type -> Type
Pair a b = (c : Type) (f : (x : a) (y : b) -> c) -> c

pair : {a b : Type} -> a -> b -> Pair a b
pair x y c f = f x y

fst : (a b : Type) -> Pair a b -> a
fst a b p = p a (λ x y → x)

snd : (a b : Type) -> Pair a b -> b
snd a b p = p b (λ x y → y)

swap : (a b : Type) -> Pair a b -> Pair b a
swap a b p c f = p c (λ x y → f y x)
