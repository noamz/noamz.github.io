[CSE301](https://www.lix.polytechnique.fr/Labo/Noam.ZEILBERGER/teaching/CSE301/)

# Lab 4 (lambda calculus and propositions-as-types)

## General instructions

* The exercises below can be done in any order.  You should try to
  complete the non-optional exercises, although it is okay if you do
  not manage to finish them all before the deadline.
  Sections containing mandatory exercises are indicated in blue, sections
  containing optional ones in red, and sections containing a mix of both in purple.

* You should not use any external libraries, but it is okay to import
  functions from the [standard library](http://hackage.haskell.org/package/base).

* Download the template file [`Lab4.hs`](Lab4.hs), put all your
  solutions in this file, and upload it to Moodle before the deadline.
  Make sure that you submit a working Haskell file!

## Introduction

This lab is about both untyped and simply-typed lambda calculus, as were introduced in [Lecture 3](../Slides/LambdaSlides.pdf).
The following sections of Peter Selinger's [lecture notes on the lambda calculus](https://arxiv.org/pdf/0804.3434.pdf) may be helpful for more precise formal definitions of the various notions, as well as examples:

* Section 2 for the basic syntax of lambda calculus, as well as notions such as α-equivalence, substitution, and β-reduction.

* Section 3 for examples of programming in untyped lambda calculus.

* Section 6 for the definition of simply-typed lambda calculus and its connection to intuitionistic natural deduction.

* Sections 8 and 9 for discussions of polymorphism and type inference.

If you have any questions about these topics, of course feel free to raise them during (or after) lab!

## Programming in untyped lambda calculus

```haskell
--- Programming in untyped lambda calculus
```

The next exercises will ask you to define various untyped lambda expressions computing different functions, and to test these definitions by running them on a few inputs.
Of course the latter can be done by performing β-reduction by hand, but you might find it more fun to use one of the lambda calculus interpreters available online, such as George Kaye's [λ-term visualiser](https://www.georgejkaye.com/lamviz/visualiser/) (demo'd in class), or Alec Minchington's [Lambster](https://lambster.dev/).
(It is certainly possible to write your own interpreter for untyped lambda calculus in Haskell, and you may eventually be asked to write one!)

You should record your solutions as comments in your Haskell file in the format `<name> = <λ-expression>`.
For example, the encodings of booleans and natural numbers and operations on them that we saw in class could be entered as follows:

```haskell
-- Encodings of booleans and natural numbers from class
{-
true = \x.\y.x
false = \x.\y.y
not = \b.\x.\y.b y x
and = \b.\c.b c false
zero = \f.\x.x
one = \f.\x.f x
two = \f.\x.f (f x)
succ = \n.\f.\x.f (n f x)
add = \m.\n.m succ n
mult = \m.\n.m (add n) 0
isZero = \n.n (\b.false) true
-}
```
You can refer to any of these definitions in the λ-expression you define below, and of course you can refer to any λ-expressions you define yourself.

Let's start with some exercises to warm up...

<div class="mandatory">

Define a λ-expression `isEven` which given a Church-encoded natural
number as input, returns true or false depending on whether or not the
number is even.  For example, `isEven 1` should normalize to `false`
(= $\lambda xy.y$), and `isEven 2` should normalize to `true` (=
$\lambda xy.x$).
  
```haskell
-- Exercise 1a
{-
isEven = <your definition here>
-}
```

> Hint: remember that under the Church-encoding of natural numbers,
> the number $n$ is represented as a "function composer", which given
> a function $f$ returns a new function corresponding to the $n$-fold
> composition of $f$, that is, $n = \lambda f.\lambda x.f^n x$.  In
> this case, there is a simple function $f$ that we can iterate $n$
> times on an appropriate initial value $x$, in order to determine
> whether the number $n$ is even.  What are $f$ and $x$?

Define a λ-expression `exp` which given two Church-encoded natural
numbers as inputs, computes the first raised to the power of the
second.  For example, `exp 2 3` should normalize to the Church-numeral
8 = $\lambda f x.f(f(f(f(f(f(f(f(x))))))))$.

```haskell
-- Exercise 1b
{-
exp = <your definition here>
-}
```

> Hint: analogize from the definition of `mult`...

</div>

Untyped lambda calculus does not have a built-in mechanism for defining pairs (or anything other than functions!), but as with everything, they can be encoded.
The idea is that a pair will be represented as a (higher-order) function that applies its input to its two components.
That is, we encode the tuple $(e_1, e_2)$ by:
$$
(e_1, e_2) \mathbin{\overset{\mathrm{def}}=} \lambda f.f\ e_1\ e_2
$$
Under this representation, the first and second projections are easily defined by application _to_ the functions $\lambda x.\lambda y.x$ and $\lambda x.\lambda y.y$ respectively:
$$
\pi_1 e \mathbin{\overset{\mathrm{def}}=} e\ (\lambda x.\lambda y.x)
\qquad
\pi_2 e \mathbin{\overset{\mathrm{def}}=} e\ (\lambda x.\lambda y.y)
$$

For reference, let's write down these encodings as comments:

```haskell
-- Encodings of pairing and projections
{-
pair = \x.\y.\f.f x y
fst = \p.p (\x.\y.x)
snd = \p.p (\x.\y.y)
-}
```

<div class="mandatory">

Define a λ-expression `swap` which swaps the components of a pair.
For example, `swap (pair true 1)` should be β-equivalent to `pair 1 true`.

```haskell
-- Exercise 1c
{-
swap = <your definition here>
-}
```

Define a λ-expression `swapIf`, which swaps the components of its second (pair) argument just in case its first (boolean) argument is true.
For example, `swapIf true (pair true 1)` should be β-equivalent to `pair 1 true`, while `swapIf false (pair true 1)` should be β-equivalent to `pair true 1`.

```haskell
-- Exercise 1d
{-
swapIf = <your definition here>
-}
```

> Hint: recall the way that conditional expressions `if b then e else e'` are represented for the Church-booleans...

</div>

For being such a simple operation, the predecessor function on natural numbers
$$
n \mapsto \begin{cases} 0 & n = 0 \\ n-1 & n > 0 \end{cases}
$$
is surprisingly tricky to define in untyped lambda calculus, with Kleene reporting to have found the inspiration for a really clever trick at the dentist's office.
To understand the trick, it might help to first try to understand how a similar trick can be used to define a slightly more complicated function.

<div class="optional">

Without using a fixed point operator, define a λ-expression `fib` that given a Church-encoded natural number $n$ as input, returns the $n$th Fibonacci number as output.

```haskell
-- Exercise 1e (optional)
{-
fib = <your definition here>
-}
```

> Hint: The idea is similar to the one we used to define a linear-time version of Fibonacci
> in [Lecture 1](../Notes/DataNotes.pdf) by first defining a function that takes
> an extra pair of accumulator parameters.  Here, we can use the natural number $n$ provided
> as input to iterate a function $(a,b) \mapsto (b,a+b)$ starting from an appropriate initial seed,
> and project out the first component once the iteration is done.


Now, using your experience defining the Fibonacci sequence, define the predecessor function as a λ-expression.

```haskell
-- Exercise 1e (optional)
{-
pred = <your definition here>
-}
```

> Hint: Again, the idea is to iterate an appropriate function on pairs, and then project out the first component.  But what function to iterate?...

</div>

As we discussed in class, fixed point operators can be used to encode general recursive functions in untyped lambda calculus.
The first fixed point combinator was discovered by Curry (the famous "Y combinator", not to be confused with the startup accelerator), and another interesting one was introduced by Turing in his proof of the equivalence between λ-definability and Turing-machine computability:
```haskell
-- Curry's and Turing's fixed point operators
{-
Y = \x.(\y.x(y y))(\y.x (y y))
Theta = (\x.\y.y (x x y)) (\x.\y.y (x x y))
-}
```

<div class="optional">
The [Collatz conjecture](https://en.wikipedia.org/wiki/Collatz_conjecture) states that starting from any positive natural number $n \ge 1$, iteratively applying the function
$$
f(n) = \begin{cases}\frac{n}{2} & \text{if }n\text{ is even} \\ 3n+1 & \text{if }n\text{ is odd} \end{cases}
$$
will eventually reach the number 1. That is, for all $n \ge 1$, there exists a $k$ such that $f^k(n) = 1$ (conjecturally).

Using a fixed point operator, write a λ-expression `collatz` that given a Church-encoded natural number $n$, returns the smallest natural number $k$ such that $f^k(n) = 1$.
If no such number exists (because the Collatz conjecture is false), your function is allowed to not terminate.

```haskell
-- Exercise 1f (optional)
{-
collatz = <your definition here>
-}
```

</div>

## Simply-typed lambda calculus and type inference

```haskell
--- STLC and type inference
```

For reference, let's recall here the introduction and elimination rules for function types in simply-typed lambda calculus (STLC):

$$
\frac{\Gamma,x:A \vdash e : B}{\Gamma \vdash \lambda x.e : A \to B}{\to}I
\qquad
\frac{\Gamma \vdash e_1 : A \to B \quad \Delta \vdash e_2 : A}{\Gamma,\Delta \vdash e_1\ e_2 : B}{\to}E
$$

Given an untyped λ-expression, we can ask whether it can be typed by these rules (together with the structural rules and the $id$ rule), and if so, what is its _most general_ type.
(It is a special property of STLC that if a term is typable then it has a most general type, also known as a _principal type_.)

For example, the expression $\lambda xyz.x\ (y\ z)$ is simply-typable, with most general type $(b \to c) \to (a \to b) \to (a \to c)$.
On the other hand, the expression $(\lambda x.x\ x)(\lambda x.x\ x)$ is not typable.
In both cases, we can get the GHC interpreter to quickly give us this information using the `:t` directive:
```hs
*Main> :t \x y z -> x (y z)
\x y z -> x (y z) :: (t1 -> t2) -> (t3 -> t1) -> t3 -> t2
*Main> :t (\x -> x x) (\x -> x x)

<interactive>:1:22: error:
    • Occurs check: cannot construct the infinite type: t0 ~ t0 -> t
    • In the first argument of ‘x’, namely ‘x’
      In the expression: x x
      In the first argument of ‘\ x -> x x’, namely ‘(\ x -> x x)’
    • Relevant bindings include
        x :: t0 -> t (bound at <interactive>:1:15)
```
But it is worth trying to understand the process that GHC goes through in order to compute these results.

Since $\lambda xyz.x\ (y\ z)$ is a lambda abstraction, for it to be typed using the ${\to}I$ rule, it would need to have a type $A$ of the form $A = X_1 \to B$ where $x:X_1 \vdash \lambda yz.x\ (y\ z) : B$.
By the same argument repeated twice, $B$ must be of the form $B = X_2 \to (X_3 \to X_4)$ where $x:X_1, y:X_2, z:X_3 \vdash x\ (y\ z) : X_4$.
Now, since $x\ (y\ z)$ is an application, and the variable $x$ being applied is assumed to have type $X_1$, to use the ${\to}E$ rule we must have $X_1 = X_5 \to X_4$ for some $X_5$ with $y\ z : X_5$.
Repeating the argument, since the variable $y$ being applied in $y\ z$ is assumed to have type $X_2$ while the argument $z$ is assumed to have type $X_3$, we must have $X_2 = X_3 \to X_5$.
Combining all of these constraints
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
which indeed is equivalent up to renaming/parenthesization with $(b \to c) \to (a \to b) \to (a \to c)$
and `(t1 -> t2) -> (t3 -> t1) -> t3 -> t2`.

On the other hand, for $(\lambda x.x\ x)(\lambda x.x\ x)$ to be typed using the ${\to}E$ rule, we need to first type the subexpression $\lambda x.x\ x$.
Since it is a lambda abstraction, we can try to assign it some type $A \to B$ where $x : A \vdash x\ x : B$.
Now, the variable $x$ is both the function and the argument of the application $x\ x$.
Since the argument is assumed to have type $A$, for the result to have type $B$ we need that $A = A \to B$.
But this equation is impossible to satisfy with finite types, and so the subexpression $\lambda x.x\ x$ is not simply-typable, and hence neither is the larger expression $(\lambda x.x\ x)(\lambda x.x\ x)$.

For a more detailed description of a type inference algorithm for STLC, you can read Section 9 of Selinger's notes, as well as the Wikipedia article on the [Hindley-Milner type system](https://en.wikipedia.org/wiki/Hindley%E2%80%93Milner_type_system).

<div class="mandatory">

For each of the untyped λ-expressions below,
$$
e_1 = \lambda fx. f\ x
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

You should try to do this first without asking the GHC interpreter, and then verify your answer using GHC.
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

<div class = "mandatory">

Come up with Haskell functions with the polymorphic types below (there may be more than one valid answer).

```haskell
-- Exercise 2b
fn1 :: a -> b -> (a -> b -> c) -> c
fn1 = undefined
fn2 :: a -> b -> (a -> b -> c) -> (a,b,c)
fn2 = undefined
fn3 :: ([a] -> b) -> a -> b
fn3 = undefined
fn4 :: ((a -> a) -> b) -> b
fn4 = undefined
```

</div>


<div class = "optional">

Is there a simply-typed λ-expression whose _most general_ type is $(a \to a) \to a$, where $a$ is a type variable?
Show how, or explain why it is not possible.

```haskell
-- Exercise 2c (optional)
{-
mysterylam = ??
-}

```

What about in Haskell? Is it possible to write a function in Haskell whose most general type is $(a \to a) \to a$?
Show how, or explain why it is not possible.

```haskell
-- Exercise 2d (optional)
mysteryfn = undefined
```

</div>


## Bidirectional typing

```haskell
--- Bidirectional typing
```

The kind of Hindley-Milner-style type inference used in Haskell and OCaml has the good feature that the programmer can get away with placing very few type annotations in the program, but it also has the bad feature that the programmer can get away with placing very few type annotations in the program.
Besides being a lightweight form of documentation, type annotations are an important mechanism for informing the type checker of the programmer's intention, and thereby allowing it to return better error messages when things go wrong.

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
    • Relevant bindings include prod :: t (bound at Lab4Sols.hs:135:1)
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
then GHC produces a somewhat better error message (at least it correctly identifies the second clause!),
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
        xs :: [a] (bound at Lab4Sols.hs:137:9)
        x :: a (bound at Lab4Sols.hs:137:7)
        prod :: [a] -> a (bound at Lab4Sols.hs:136:1)
    |
137 | prod (x:xs) = x (*) prod xs
    |               ^^^^^^^^^^^^^
Failed, no modules loaded.
```
although it might still take the programmer some time to understand how to fix the bug.

Much research has been carried out on the design of type systems to maximize expressivity and ease-of-use while still providing robust error messages, but it remains an open problem.
In this exercise, we will explore another corner of the design space known as **bidirectional typing**, which in general requires more type annotations on the part of the programmer, but has the advantage of better localizing type errors.

To define a bidirectional type system for STLC, we begin by introducing a pair of typing judgments:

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

In words, this says that to check $e$ against a type $B$ (in a given context Γ), we can try to synthesize a type $A$ for $e$ (in the same context) and check that $A = B$.

Finally, it can be observed that the above rules only allow type checking expressions in β-normal form.
Indeed, to check an application of the form $(\lambda x.e_1)\ e_2$, we would need to synthesize a type for the subexpression $\lambda x.e_1$, but so far we have only given a checking rule for abstractions.

An elegant way of resolving this issue is to allow subexpressions to include explicit type annotations, which then synthesize the type of the annotation assuming that the expression checks against that type:

$$
\frac{\Gamma \vdash e\Leftarrow A}{\Gamma \vdash (e:A) \Rightarrow A}\qquad
$$

A nice property of the bidirectional type system for STLC is that type annotations are only ever needed at the location of a β-redex.

The goal of this exercise will be to write a bidirectional type checker for STLC in Haskell.
We are not going to implement any fancy parsing or pretty-printing, and instead just work with raw data types of types and expressions.

Let's begin by introducing a data type of simple types:

```haskell
data Ty = TV Int | Fn Ty Ty
    deriving (Show,Eq)
```

That is, a simple type (represented by a value of type `Ty`) is either a type variable (built using the constructor `TV`) or a function type (built using the constructor `Fn`).
Note we make the choice to use integers to stand for the names of type variables.

Next we'll introduce a data type of λ-expressions with embedded type annotations:

```haskell
data Expr = V Int | A Expr Expr | L Int Expr | Ann Expr Ty
    deriving (Show,Eq)
```

That is, an expression is either a variable (`V`), an application (`A`), a lambda abstraction (`L`), or a type
annotation.  Again we make the choice to use integers to stand for the names of (expression) variables.

For example, here is the representation of the expression $\lambda xyz.x\ (y\ z)$:
```haskell
bcomp = L 0 $ L 1 $ L 2 $ A (V 0) (A (V 1) (V 2))
```
and here is the representation of the annotated expression $(\lambda fx.f\ x : (a \to a) \to (a \to a))\ (\lambda x.x)$:
```haskell
oneid = A (Ann (L 0 $ L 1 $ A (V 0) (V 1)) (Fn (Fn (TV 0) (TV 0)) (Fn (TV 0) (TV 0)))) (L 0 $ V 0)
```

To define the checking and synthesis typing judgments, we'll represent typing contexts as lists of pairs of an integer (denoting a variable name) together with a corresponding type.
    It is convenient to introduce a type synonym:

```haskell
type TyCxt = [(Int,Ty)]
```

Finally, our goal is to define functions

```haskell
check :: TyCxt -> Expr -> Ty -> Bool
synth :: TyCxt -> Expr -> Maybe Ty
```

satisfying the following specifications: `check Γ e A` should evaluate to `True` just in case $\Gamma \vdash e \Leftarrow A$, and otherwise evaluate to `False`, while `synth Γ e` should evaluate to `Just A` just in case $\Gamma \vdash e \Rightarrow A$, and otherwise evaluate to `Nothing`.

<div class="mandatory">

Based on the typing rules explained above, complete the definitions:

```haskell
-- Exercise 3
check = undefined
synth = undefined
```

Here are a few examples that you can use for testing (but don't hesitate to write your own test cases!):

```hs
> check [] (L 0 $ V 0) (Fn (TV 0) (TV 0))
True
> check [] (L 0 $ V 0) (Fn (TV 0) (TV 1))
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

To learn more about the history of bidirectional typing and its various applications, you may be interested in this [survey article](https://www.cl.cam.ac.uk/~nk480/bidir-survey.pdf) by Jana Dunfield and Neel Krishnaswami.
