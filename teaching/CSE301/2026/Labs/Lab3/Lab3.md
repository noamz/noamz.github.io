[CSE301](https://noamz.org/teaching/CSE301/)

# Lab 3 (lambda calculus and typing)

## General instructions

* Download the template file [`Lab3.hs`](Lab3.hs) and put all your
  solutions in this file.  You do not need to hand anything in, but
  you should try to complete all of the "non-optional" questions by the
  end of the lab following the associated lecture.

* Please ask questions to your human classmates and teachers, and don't hesitate to ask for feedback.

* You should not use any external libraries, but it is okay to import
  functions from the [standard library](http://hackage.haskell.org/package/base).

## Introduction

This lab concerns both untyped and typed lambda calculus.
You may want to review the lecture notes on [lambda calculus and typing](../../Notes/LambdaNotes) as well as parts of [Peter Selinger's lecture notes on the lambda calculus](https://arxiv.org/pdf/0804.3434.pdf) (more specific references are given below).
Of course if you feel uncertain about any lambda calculus concepts, please ask!

## Alpha-equivalence and substitution

(References: §1-3 of Lecture 3; §2 of Selinger.)

```haskell
--- I. Untyped lambda calculus

import Data.List
```

Our aim in this first part is to gain a better understanding for a few of the fundamental operations on untyped lambda expressions by implementing them for ourselves in Haskell.
We will use a simple data type of lambda expressions:

```haskell
type Var = String
data LExp = V Var | A LExp LExp | L Var LExp
  deriving Show
```

where the constructors respectively build `V`ariables, `A`applications, and `L`ambda abstractions.
Note that we choose to represent variable names naively as strings, although there are many other possibilities (including the popular [De Bruijn indices](https://en.wikipedia.org/wiki/De_Bruijn_index)).
For convenience, we automatically derive an instance of Show&mdash;but not for Eq, which we will implement below as alpha equivalence.

Here as examples are the representations of the expressions $\lambda x.x$, $\lambda xyz.x\,z\,y$, and $\lambda a.y\, (y\,a)$:

```haskell
exp1, exp2, exp3 :: LExp
exp1 = L "x" (V "x")
exp2 = L "x" (L "y" (L "z" (A (A (V "x") (V "z")) (V "y"))))
exp3 = L "a" (A (V "y") (A (V "y") (V "a")))
```

One of the first things that is important to know about a lambda expression is its _free_ variables, i.e., those variables that are not bound by lambda abstractions.
The list of free variables in an expression can be easily computed recursively, as we do below (we use the `union` operation from `Data.List` in order to avoid double-counting distinct occurrences of the same free variable):

```haskell
free :: LExp -> [Var]
free (V x)     = [x]
free (A t1 t2) = free t1 `union` free t2
free (L x t1)  = free t1 \\ [x]
```

For example:
```hs
> free exp1
[]
> free exp2
[]
> free exp3
["y"]
```

Two expressions with the same free variables are alpha-equivalent if they only differ by renaming of bound variables.
The following series of questions guides you to implementing an alpha equivalence test.

<div class="mandatory">

Write a higher-order function `rename f e`
that recursively applies a variable renaming provided by a function `f :: Var -> Var`
over all of the variable names in a lambda expression `e :: LExp`.
For this problem, you do not need to distinguish between free and bound variables, simply applying `f` to all of the variable names in `e`.

```haskell
-- Exercise 1a
rename :: (Var -> Var) -> LExp -> LExp
rename f e = undefined
```

Examples:

```hs
> rename id exp2
L "x" (L "y" (L "z" (A (A (V "x") (V "z")) (V "y"))))
> rename (const "x") exp2
L "x" (L "x" (L "x" (A (A (V "x") (V "x")) (V "x"))))
```

Next implement a function `swapvars (x,y) e` that swaps all occurrences of the variable names `x` and `y` in the expression `e`, by an appropriate invocation of `rename`.

```haskell
-- Exercise 1b
swapvars :: (Var,Var) -> LExp -> LExp
swapvars = undefined
```

Examples:

```hs
> swapvars ("x","a") exp1
L "a" (V "a")
> swapvars ("x","y") exp2
L "y" (L "x" (L "z" (A (A (V "y") (V "z")) (V "x"))))
```

Alpha equivalence of lambda expressions can be defined inductively as follows:

* two variables $x$ and $x'$ are $\alpha$-equivalent just in case they are literally equal;

* two applications $e_1\, e_2$ and $e_1'\, e_2'$ are $\alpha$-equivalent just in case $e_i$ is $\alpha$-equivalent to $e_i'$ for $i \in \{1,2\}$;

* two abstractions $\lambda x.e$ and $\lambda x'.e'$ are $\alpha$-equivalent just in case $e$ is $\alpha$-equivalent to $e'_x$, where $e'_x$ denotes the result of swapping all occurrences of $x'$ and $x$ in $e'$.

Based on this description, implement a function `alphaEq e1 e2` that tests two expressions for alpha equivalence, which we will use to define an Eq-instance for LExp.

```haskell
-- Exercise 1c
alphaEq :: LExp -> LExp -> Bool
alphaEq e1 e2 = undefined

instance Eq LExp where
  t1 == t2 = alphaEq t1 t2
```

Example outputs (after implementing `alphaEq` correctly):
```hs
> exp1 == exp1
True
> exp1 == L "a" (V "a")
True
> exp1 == L "a" (V "b")
False
> exp2 == L "a" (L "b" (L "c" (A (A (V "a") (V "c")) (V "b"))))
True
```

</div>

Finally we want to implement substitution, which is the fundamental operation on lambda expressions used to define $\beta$-reduction $(\lambda x.e)\,d \to e[d/x]$.

The formal definition of capture-avoiding substitution $e[d/x]$ may be found in the lecture notes (and in Selinger's notes), and is copied below:

$$\begin{align*}
y[d/x] &= \begin{cases}d & \text{if }x = y \\ y & \text{if }x\ne y\end{cases} \\
(e_1\ e_2)[d/x] &= (e_1[d/x])\ (e_2[d/x]) \\
(\lambda x.e')[d/x] &= \lambda x.e'  \\
(\lambda y.e')[d/x] &= \lambda y.(e'[d/x]) & \text{if }x\ne y\text{ and }y\notin free(d) \\
(\lambda y.e')[d/x] &= \lambda z.(e'\{z/y\}[d/x]) & \text{if }x\ne y\text{ and }y\in free(d)\text{ and }z\text{ fresh}
\end{align*} $$

Here the notation $e'\{z/y\}$ means to swap $z$ for $y$ in $e'$.

<div class="mandatory">

Implement a function `subst (d,x) e` that computes the capture-avoiding substitution $e[d/x]$.

```haskell
-- Exercise 1d
subst :: (LExp,Var) -> LExp -> LExp
subst = undefined
```

You basically have to translate the formal definition of capture-avoiding substitution given above into Haskell code.
It's very easy to make a bug, so do it carefully!
You also have to decide how to compute the "fresh" variable $z$ in the last clause of the definition.
Since we are representing variables as strings, one possible approach would be to collect the names of all the free variables of the expressions involved, and define a new string that comes lexicographically later than all of them.

Here are some examples, noting that the output is only uniquely determined up to alpha equivalence so that it is okay if your output differs by renaming of bound variables:

```hs
> subst (exp1, "y") (A (V "y") (V "y"))                  -- (y y)[λx.x/y] = (λx.x)(λx.x)
A (L "x" (V "x")) (L "x" (V "x"))
> subst (V "d","x") (A (V "x") (L "x" (L "y" (V "x"))))  -- (x (λx.λy.x))[d/x] = d (λx.λy.x)
A (V "d") (L "x" (L "y" (V "x")))
> subst (L "a" (A (V "y") (V "a")),"x") (L "y" (A (V "x") (V "y")))  -- (λy.x y)[λa.y a/x] = λy'.(λa.y a) y'
L "y'" (A (L "a" (A (V "y") (V "a"))) (V "y'"))
```
</div>

## Simply-typed lambda calculus and principal type inference

(References: §4-5 of Lecture 3; §6+§9 of Selinger.)

```haskell
--- II. STLC and principal type inference
```

The aim of this part is to get a better understanding of how type inference works in Haskell, by considering a few examples of simple type inference for lambda expressions.

Before any examples, let's recall the formal typing rules of simply-typed lambda calculus (using inference rule notation where the judgments above the line represent premises and the judgment below the line is the conclusion):

$$
\frac{x:A \in \Gamma}{\Gamma \vdash x:A}
\qquad
\frac{\Gamma,x:A \vdash e : B}{\Gamma \vdash \lambda x.e : A \to B}
\qquad
\frac{\Gamma \vdash e_1 : A \to B \quad \Gamma \vdash e_2 : A}{\Gamma \vdash e_1\ e_2 : B}
$$

Here the underlying judgment $\Gamma \vdash e:B$ takes an expression $e$, a _typing context_ $\Gamma = x_1:A_1,\dots,x_n:A_n$, and a type $B$.  The judgment asserts that $e$ has type $B$ under the assumption that its free variables have the types in $\Gamma$.

For example, here is a derivation that the expression $\lambda f.\lambda x. f\ x$ has type $(o \to o) \to (o \to o)$:

$$
\frac{
\frac{\displaystyle f : o \to o \in f : o \to o,x : o}{\displaystyle f : o \to o,x : o \vdash f : o \to o}\qquad
\frac{\displaystyle x:o \in f : o \to o,x : o}{\displaystyle f : o \to o,x : o \vdash x : o}
}
{
\frac{
\frac{\displaystyle f : o \to o,x : o \vdash f\ x : o}
{\displaystyle f : o \to o \vdash \lambda x. f\ x : o \to o}}
{\displaystyle\lambda f.\lambda x. f\ x : (o \to o) \to (o \to o)}}
$$

Now, an important property of simple typing is that if an expression is typable then it always has a "best" type, called its _principal type_.
Formally, this means that to check whether the expression has some given type, it is necessary and sufficient to check whether that type is an *instance* of the principal type under a substitution for type variables.

For example, the principal type of $\lambda f.\lambda x. f\ x$ is $(a \to b) \to (a \to b)$.  It is easy to check that $(o \to o) \to (o \to o)$ is an instance of this more general type, substituting $o$ for both $a$ and $b$.

Let's consider two more examples:

* $\lambda xyz.x\ (y\ z)$ is simply-typable, with most general type $(b \to c) \to (a \to b) \to (a \to c)$
* $(\lambda x.x\ x)(\lambda x.x\ x)$ is not typable

In both cases, we can get the GHC interpreter to quickly give us this information using the `:type` command (which abbreviates to `:t`):
```hs
ghc> :t \x y z -> x (y z)
\x y z -> x (y z) :: (t1 -> t2) -> (t3 -> t1) -> t3 -> t2
ghc> :t (\x -> x x) (\x -> x x)

<interactive>:1:22: error:
    • Occurs check: cannot construct the infinite type: t0 ~ t0 -> t
    • In the first argument of ‘x’, namely ‘x’
      In the expression: x x
      In the first argument of ‘\ x -> x x’, namely ‘(\ x -> x x)’
    • Relevant bindings include
        x :: t0 -> t (bound at <interactive>:1:15)
```
Let's take a moment to understand the process that GHC goes through in order to compute these results, which is essentially a big constraint solving problem.

The expression $\lambda xyz.x\ (y\ z)$ is a lambda abstraction, so it would need to have a type $A$ of the form $A = X_1 \to B$ where $x:X_1 \vdash \lambda yz.x\ (y\ z) : B$.
By the same argument repeated twice, $B$ must be of the form $B = X_2 \to (X_3 \to X_4)$ where $x:X_1, y:X_2, z:X_3 \vdash x\ (y\ z) : X_4$.
Since $x\ (y\ z)$ is an application, and the variable $x$ being applied is assumed to have type $X_1$, we must have $X_1 = X_5 \to X_4$ for some $X_5$ with $y\ z : X_5$.
Repeating the argument, since the variable $y$ being applied in $y\ z$ is assumed to have type $X_2$ while the argument $z$ is assumed to have type $X_3$, we must have $X_2 = X_3 \to X_5$.

*Combining all of these constraints*
$$
A = X_1 \to B \qquad
B = X_2 \to X_3 \to X_4 \qquad
X_1 = X_5 \to X_4 \qquad
X_2 = X_3 \to X_5
$$
and simplifying them, we derive that the most general type for $\lambda xyz.x\ (y\ z)$ is
$$
A = (X_5 \to X_4) \to (X_3 \to X_5) \to (X_3 \to X_4)
$$
This is indeed equivalent up to renaming of type variables with the type $(b \to c) \to (a \to b) \to (a \to c)$
that we claimed was its principal type, and also with the output of the interpreter `(t1 -> t2) -> (t3 -> t1) -> t3 -> t2`.

On the other hand, for the expression $(\lambda x.x\ x)(\lambda x.x\ x)$ to be typed, we would need to first type the subexpression $\lambda x.x\ x$.
Since it is a lambda abstraction, we can try to assign it some type $A \to B$ where $x : A \vdash x\ x : B$.
Now, the variable $x$ is both the function and the argument of the application $x\ x$.
Since the argument is assumed to have type $A$, for the result to have type $B$ we need that $A = A \to B$.
But this equation is impossible to satisfy with finite types, and so the subexpression $\lambda x.x\ x$ is not simply-typable.
Hence neither is the larger expression $(\lambda x.x\ x)(\lambda x.x\ x)$.

<div class="mandatory">

For each of the untyped λ-expressions below,
$$
e_1 = \lambda fx. x
\quad
e_2 = \lambda fx. f\ (f\ x)
\quad
e_3 = \lambda x.x\ (\lambda y.y)
$$
$$
e_4 = \lambda x y.x\ y\ y
\quad
e_5 = \lambda xy.x\ (y\ y)
\quad
e_6 = \lambda xy.x\ (y\ x)
$$
determine:

1. Whether it has a simple type, and

2. If so, determine its most general type.

You should try to do this first by reasoning as above without asking the GHC interpreter, and then verify your answer using GHC.
Record your answers as comments below.
(You do not need to give a full derivation, but try to understand for yourself why the answer is what it is.)

```haskell
-- Exercise 2a
{-
e1 :: ??
e2 :: ??
e3 :: ??
e4 :: ??
e5 :: ??
e6 :: ??
-}

```

</div>

Conversely, we can also consider the problem backwards, and starting from a type try to find a corresponding expression with that type.
Often, knowing that a function has a polymorphic type [can tell you a lot about that function](https://dl.acm.org/doi/10.1145/99370.99404).
For example, the *only* pure lambda expression that can be assigned polymorphic type $a \to a$ is the identity function $\lambda x.x$ (although in Haskell the type $a \to a$ also admits a few other less savory inhabitants, such as the expression `undefined`).

<div class = "mandatory">

Come up with Haskell functions with the polymorphic types below.
There may be more than one valid answer, but we do not accept `undefined` as an answer.

```haskell
-- Exercise 2b
fn1 :: a -> b -> (a -> b -> c) -> c
fn1 = undefined
fn2 :: (a -> b) -> (b -> b -> a) -> (a -> a)
fn2 = undefined
fn3 :: ([a] -> b) -> a -> b
fn3 = undefined
fn4 :: ((a -> a) -> b) -> b
fn4 = undefined
```

</div>


<div class = "optional">

Is there a simply-typed λ-expression whose principal type is $(a \to a) \to a$?
Why or why not?

```haskell
-- Exercise 2c (optional)
{-
mysterylam = ??
-}

```

What about in Haskell? Is it possible to write a function in Haskell whose most general type is $(a \to a) \to a$, without using the expression `undefined` or throwing an exception?
Show how, or explain why it is not possible.

```haskell
-- Exercise 2d (optional)
mysteryfn = undefined
```

</div>

## Part 3 (optional) : Implementing a bidirectional type checker

(References: §5.3 of Lecture 3; survey article on [Bidirectional Typing](https://arxiv.org/pdf/1908.05839) by Jana Dunfield and Neel Krishnaswami.)

```haskell
--- III. Bidirectional typing
```

The fact that the programmer can get away with placing very few type annotations in programming languages like Haskell and OCaml is both a benefit and a drawback.
Besides being an important form of documentation, type annotations are one of the main mechanisms for a programmer to get across their intention to the programming environment, and in particular to allow the type checker to return better error messages when things go wrong.

Since pure type inference amounts to a global constraint solving problem, it can sometimes be difficult to localize the source of a type checking error.
For example, consider the following code sample (adapted from the article [Understanding beginners' mistakes with Haskell](https://doi.org/10.1017/S0956796815000179)), which was intended to define a recursive function multiplying the elements of a list:

```hs
prod [] = 1
prod (x:xs) = x (*) prod xs
```

When trying to load a file containing this definition, GHC returns the following somewhat inscrutable error message:

```
    • Occurs check: cannot construct the infinite type:
        t
        ~
        [(Integer -> Integer -> Integer) -> t -> t0 -> Integer] -> Integer
    • Relevant bindings include prod :: t (bound at Lab3.hs:135:1)
    |
135 | prod [] = 1
    | ^^^^^^^^^^^...
Failed, no modules loaded.
```

Notice that GHC complains about the first clause of the definition `prod [] = 1`, although the real source of the bug is the second clause `prod (x:xs) = x (*) prod xs`, where the programmer has written `(*)` instead of `*`.
If we preface the definition by a type declaration:
```hs
prod :: Num a => [a] -> a
```
then GHC produces a somewhat better error message (at least it correctly identifies the second clause),
```
    • Occurs check: cannot construct the infinite type:
        a
        ~
        (Integer -> Integer -> Integer)
        -> ([Integer] -> Integer) -> [a] -> a
    • The function ‘x’ is applied to three arguments,
      but its type ‘a’ has none
      In the expression: x (*) prod xs
      In an equation for ‘prod’: prod (x : xs) = x (*) prod xs
    • Relevant bindings include
        xs :: [a] (bound at Lab3.hs:137:9)
        x :: a (bound at Lab3.hs:137:7)
        prod :: [a] -> a (bound at Lab3.hs:136:1)
    |
137 | prod (x:xs) = x (*) prod xs
    |               ^^^^^^^^^^^^^
```
although it might still take the programmer some time to understand how to fix the bug.

Here is another example of a slightly buggy function:

```hs
revString :: String -> String
revString str = foldl (flip (++)) [] str
```

The programmer had in mind a slick definition of list reversal using fold-left (`reverse = foldl (flip (:)) []`), but used list concatenation `(++)` in place of the cons'ing operation `(:)`.
However, the type checker mislocates the error, complaining about the type of the argument `str`:

```
    • Couldn't match type ‘Char’ with ‘[Char]’
      Expected type: [[Char]]
        Actual type: String
    • In the third argument of ‘foldl’, namely ‘str’
      In the expression: foldl (flip (++)) [] str
      In an equation for ‘revString’:
          revString str = foldl (flip (++)) [] str
  |
2 | revString str = foldl (flip (++)) [] str
  |                                      ^^^
```

The reason for the misdirection is that the type checker is able to satisfy all of the constraints to find a principal type for the subexpression `foldl (flip (++)) []`, up until the point where it is applied to an argument of type `String`.

Much research has been carried out on the design of type systems to maximize expressivity and ease-of-use while still providing robust error messages, but it remains an open problem.
In this exercise, we will explore another corner of the design space known as *bidirectional typing*, which in general requires more type annotations on the part of the programmer, but has the advantage of better localizing type errors.

To define a bidirectional type system for STLC, we begin by introducing a pair of *checking* and *synthesis* judgments that refine the basic typing judgment $\Gamma \vdash e : A$ from above:

* a *checking judgment* $\Gamma \vdash e \Leftarrow A$, which given a typing context $\Gamma$, a λ-expression $e$, and a type $A$, determines whether $e$ has the type $A$ in the typing context $\Gamma$.

* a *synthesis judgment* $\Gamma \vdash e \Rightarrow A$, which given a typing context $\Gamma$ and a λ-expression $e$, returns the most general type $A$ for $e$ in the typing context $\Gamma$, if it exists (i.e., if $e$ is typable in $\Gamma$).

For each of the different kinds of λ-expressions we either have a checking rule or a synthesis rule,

$$
\frac{x:A \in \Gamma}{\Gamma \vdash x \Rightarrow A}
\qquad
\frac{\Gamma \vdash e_1 \Rightarrow A \to B \quad \Gamma \vdash e_2 \Leftarrow A}{\Gamma \vdash e_1\ e_2 \Rightarrow B}
\qquad
\frac{\Gamma,x:A \vdash e \Leftarrow B}{\Gamma \vdash \lambda x.e \Leftarrow A \to B}
$$
which can be read as follows:

* if the binding $x:A$ is in the context Γ, then the variable $x$ synthesizes type $A$ in Γ;
* if $e_1$ synthesizes type $A \to B$ in context Γ, and $e_2$ checks against type $A$ in the same context, then the application $e_1\ e_2$ synthesizes type $B$ in the same context;
* the abstraction $\lambda x.e$ checks against type $A \to B$ in context Γ if $e$ checks against type $B$ in Γ extended with the binding $x:A$.

We also need to include a rule for passing from synthesis to checking:

$$
\frac{\Gamma \vdash e\Rightarrow A \quad A = B}{\Gamma \vdash e \Leftarrow B}
$$

In words, this says that to check $e$ against a type $B$ (in a given context), we can try to synthesize a type $A$ for $e$ (in the same context) and check that $A = B$.

Finally, we add a rule that allows to synthesize a type for an expression with an explicit type annotation:

$$
\frac{\Gamma \vdash e\Leftarrow A}{\Gamma \vdash (e:A) \Rightarrow A}\qquad
$$

An elegant property of the bidirectional type system is that such type annotations are only ever needed at β-redices.

The goal of this exercise will be to write a simple bidirectional type checker for simply-typed lambda calculus.
Let's begin by introducing a data type of simple types:

```haskell
data Ty = TV Int | Fn Ty Ty
    deriving (Show,Eq)
```

A simple type (represented by a value of type `Ty`) is either a type variable (built using the constructor `TV`) or a function type (built using the constructor `Fn`).
Note we make the choice to use integers to stand for the names of type variables.

Next we'll introduce a data type `LExp'` of λ-expressions with embedded type annotations.
(It is just a refinement of the type `LExp` we used above in your implementation of alpha-conversion and substitution.)

```haskell
data LExp' = V' Var | A' LExp' LExp' | L' Var LExp' | Ann LExp' Ty
    deriving Show
```

For example, here is the representation of the expression $\lambda xyz.x\ (y\ z)$:
```haskell
bcomp = L' "x" (L' "y" (L' "z" (A' (V' "x") (A' (V' "y") (V' "z")))))
```
and here is the representation of the annotated expression $(\lambda fx.f\ x : (a \to a) \to (a \to a))\ (\lambda x.x)$:
```haskell
oneid = A' (Ann (L' "f" (L' "x" (A' (V' "f") (V' "x")))) (Fn (Fn (TV 0) (TV 0)) (Fn (TV 0) (TV 0)))) (L' "x" (V' "x"))
```

To define the checking and synthesis typing judgments, we'll represent typing contexts as lists of pairs of a variable name together with a corresponding type.
It is convenient to introduce a type synonym:

```haskell
type TyCxt = [(Var,Ty)]
```

Finally, our goal is to define functions

```haskell
check :: TyCxt -> LExp' -> Ty -> Bool
synth :: TyCxt -> LExp' -> Maybe Ty
```

satisfying the following specifications: `check Γ e A` should evaluate to `True` just in case $\Gamma \vdash e \Leftarrow A$, and otherwise evaluate to `False`, while `synth Γ e` should evaluate to `Just A` just in case $\Gamma \vdash e \Rightarrow A$, and otherwise evaluate to `Nothing`.

<div class="optional">

Based on the typing rules explained above, complete the definitions:

```haskell
-- Exercise 3 (optional)
check = undefined
synth = undefined
```

You will probably want to begin by pattern-matching...

Here are a few examples that you can use for testing, but you should also write your own tests!

```hs
> check [] (L' "x" (V' "x")) (Fn (TV 0) (TV 0))
True
> check [] (L' "x" (V' "x")) (Fn (TV 0) (TV 1))
False
> check [] bcomp (Fn (Fn (TV 0) (TV 0)) (Fn (Fn (TV 0) (TV 0)) (Fn (TV 0) (TV 0))))
True
> check [] bcomp (Fn (Fn (TV 1) (TV 2)) (Fn (Fn (TV 0) (TV 1)) (Fn (TV 0) (TV 2))))
True
> check [] bcomp (Fn (Fn (TV 0) (TV 1)) (Fn (Fn (TV 1) (TV 2)) (Fn (TV 0) (TV 2))))
False
> check [] oneid (Fn (TV 0) (TV 0))
True
```

</div>


