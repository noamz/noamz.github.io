[CSE301](https://www.lix.polytechnique.fr/Labo/Noam.ZEILBERGER/teaching/CSE301/)

# Mini-Project: an interpreter for untyped lambda calculus

# Contents

* [Quick summary](#quick)
* [Expectations and assessment](#expectations)
* [Background and starter code](#background)
* [Description of provided modules](#modules)
    * [Expr](#Expr)
    * [PrettyExpr](#PrettyExpr)
    * [Cmd](#Cmd)
    * [Parser](#Parser)
    * [Subst](#Subst)
    * [Eval](#Eval)
    * [MyLambda](#MyLambda)
* [Possible extensions](#extensions)

<a name="quick"></a>

# Quick summary ##

The goal of this project is to write an interpreter for untyped lambda calculus
in Haskell.  By the end, you should have a stand-alone program that allows the user
to define closed lambda expressions, and to evaluate such expressions to
beta-normal form.  For example, a user session might look something like this:

```
$ ./MyLambda
> zero = \f.\x.x
> one = \f.\x.f x
> succ = \n.\f.\x.f (n f x)
> two = suc one
Variable not in scope: suc
> two = succ one
> two
\f.\x.f (f x)
> three = succ two
> 
> add = \m.\n.m succ n
> mul = \m.\n.m (add n) zero
> exp = \m.\n.n (mul m) one
> add two three
\f.\x.f (f (f (f (f x))))
> mul two three
\f.\x.f (f (f (f (f (f x)))))
> exp two three
\f.\x.f (f (f (f (f (f (f (f x)))))))
> :quit
Goodbye.
```
You might notice that the interface looks a bit like the GHC interpreter, taking the form of a [read-eval-print loop](https://en.wikipedia.org/wiki/Read%E2%80%93eval%E2%80%93print_loop) (or "REPL") &mdash; but here we aren't evaluating Haskell expressions in GHC, rather we are evaluating lambda expressions in (y)our own interpreter!

There is some code already provided to get you started, as well as suggestions for how to go about writing a working interpreter.
Once you've implemented the basic functionality of the interpreter, you can also implement any optional extensions that you like, keeping in mind that the most important criteria for this project are *correctness* and *completeness* of the basic functionality.

<a name="expectations"></a>

# Expectations and assessment

## Teamwork, deadlines, and short presentation

For this project, you may work either individually or in teams of 2-3 people.
As soon as you have decided how you would like to work on the project, please send me an [email](mailto:noam.zeilberger@polytechnique.edu), cc'ing your project partners if any (only one person from the team needs to send the email).
Please do this by the end of the day on **Wednesday, 19 October**.

The deadline for completing the mini-project is **Monday, 7 November at 12h00**, with submission via Moodle.

Each team will also be expected to give a short (~10-15 minute) oral presentation about your experience writing the interpreter, explaining the design choices that you made, and how you ensured completeness and correctness.
We will try to schedule the presentations for the week of 7-11 November.

## Assessment

The main criterion used for grading your project will be that it is *correct* and *complete*, in the sense that it implements all of the required features of the interpreter with their intended semantics, with no bugs on corner cases.
Secondary criteria include implementation of optional extensions, modularity, style, and performance (but, again, correctness is much more important than performance for this project, so you should not engage in over-optimization of your code).

Finally, a small component of the grade will be based on your presentation.

It goes without saying that all team members are expected to contribute to both the code and the presentation, 
and barring exceptional circumstances, all members of a team will receive the same grade.

<a name="background"></a>

# Background and starter code

## Untyped lambda calculus

Since this mini-project is all about implementing the untyped lambda calculus (although thankfully in a *typed* functional language!), you may want to review what we covered in class, including slides 7-21 of the [lambda calculus lecture](../Slides/LambdaSlides.pdf) and slides 9-12 of the [laziness lecture](../Slides/LazySlides.pdf), as well as Section 2 of Peter Selinger's [Lecture Notes on the Lambda Calculus](https://arxiv.org/pdf/0804.3434.pdf).
The [Wikipedia page](https://en.wikipedia.org/wiki/Lambda_calculus) on lambda calculus is not bad for looking up definitions.

If you feel uncertain about any lambda calculus concepts, don't hesitate to ask a question.

## Starter code

The file [Project.zip](Project.zip) contains a few Haskell files to get you started, some of which are already fully defined and some of which are for you to implement:

* `Expr.hs`: representation of lambda expressions and alpha-equivalence
* `PrettyExpr.hs`: basic pretty-printing of lambda expressions
* `Cmd.hs`: representation of commands for the interpreter
* `Parser.hs`: monadic parsing of expressions and commands (already functional, but which you can adapt)
* `Subst.hs`: substitution (for you to implement)
* `Eval.hs`: evaluation (for you to implement)
* `MyLambda.hs`: the top-level REPL for the interpreter (a primitive version, for you to adapt)

These are explained in more detail below.
You are free to modify any of the starter files, even the ones not labelled "for you to implement" or "to adapt", as long as you document your changes.
You may also eventually want to define additional modules in other files &mdash; again, please document your code clearly.

<a name="modules"></a>

# Description of provided modules

<hr>

<a name="Expr"></a>

## Expr

This module begins...

```hs
module Expr where
```

...by defining a simple data type of lambda expressions:

```
type Var = String
data LExp = V Var | A LExp LExp | L Var LExp
  deriving (Show,Read)
```

where the constructors respectively build `V`ariables, `A`applications, and `L`ambda abstractions.

Note that we choose to represent variables naively as strings (although there are many other possibilities that are often used in practice, such as [De Bruijn indices](https://en.wikipedia.org/wiki/De_Bruijn_index)).
For convenience, we derive instances of both Show and Read, which automatically provides us not only with a function
```hs
show :: LExp -> String
```
printing the internal representation of a lambda expression as a string, but also its (partial) inverse function
```hs
read :: String -> LExp
```
which tries to parse a string as the internal representation of a lambda expression.
In particular, we will use the automatically derived `read` function in our first version of the interpreter.

It is at times useful to classify lambda expressions by their outermost constructor, so the Expr module defines some helper functions for that:

```hs
isVar, isApp, isLam :: LExp -> Bool
isVar (V _)   = True
isVar _       = False
isApp (A _ _) = True
isApp _       = False
isLam (L _ _) = True
isLam _       = False
```

More interestingly, the module provides a function for computing the free variables in a lambda expression:

```hs
free :: LExp -> [Var]
free (V x)     = [x]
free (A t1 t2) = free t1 `union` free t2
free (L x t1)  = free t1 \\ [x]
```

Finally, the Expr module defines functions to perform renaming of variables and to test for alpha-equivalence,
using the latter to define an Eq instance for lambda expressions.

```hs
-- apply a variable renaming
rename :: (Var -> Var) -> LExp -> LExp
rename f (V x)     = V (f x)
rename f (A t1 t2) = A (rename f t1) (rename f t2)
rename f (L x t1)  = L (f x) (rename f t1)

-- apply a variable swapping
swapname :: (Var,Var) -> LExp -> LExp
swapname (x,y) = rename (\z -> if z == x then y else if z == y then x else z)

-- test for alpha-equivalence
alphaEq :: LExp -> LExp -> Bool
alphaEq (V x1)    (V x2)    = x1 == x2
alphaEq (A t1 u1) (A t2 u2) = alphaEq t1 t2 && alphaEq u1 u2
alphaEq (L x1 t1) (L x2 t2) = alphaEq t1 (swapname (x2,x1) t2)
alphaEq _         _         = False

-- equality of lambda expressions is given by alpha-equivalence
instance Eq LExp where
  t1 == t2 = alphaEq t1 t2
```

<hr>

<a name="PrettyExpr"></a>

## PrettyExpr

This module exports two functions...

```hs
module PrettyExpr (prettyLExp, printLExp) where
```

with the following types:

```hs
prettyLExp :: LExp -> String
printLExp :: LExp -> IO ()
```

The function `prettyLExp` turns the internal representation of a lambda expression into a string following standard conventions, trying to minimize the number of parentheses.
The function `printLExp` prints a lambda expression to the screen in this format followed by a newline, and is defined by
```hs
printLExp = putStrLn . prettyLExp
```
For example, the Haskell program
```hs
printLExp (L"f" (L"x" (L"y" (A (A (V"f") (V"y")) (V"x")))))
```
prints the output
```
\f.\x.\y.f y x
```

<hr>

<a name="Cmd"></a>

## Cmd

This module is short, merely introducing a data type of interpreter commands:
```hs
module Cmd where

import Expr

data Cmd = Eval LExp | Let Var LExp | Noop | Quit
  deriving (Show,Read)
```

The intended semantics of commands are as follows:

* `Eval e`: evaluate the expression e to beta-normal form, and print the result.
* `Let x e`: define x by the expression e (without printing anything); the variable x can then be used to refer to e in the rest of the interaction with the interpreter (unless it is shadowed by another `Let x e'` command).
* `Noop`: don't do anything (a.k.a., a "no-op").
* `Quit`: quit the interpreter.

It is up to you to implement this intended semantics in your interpreter!
(In the file MyLambda.hs, described below.)

<hr>

<a name="Parser"></a>

## Parser <span style="color:purple">(already functional, but which you can adapt)</span>

This module implements parsing of expressions and commands, based on the technique of *monadic parsing*.
It begins by defining the following type of parsers for values of an arbitrary type:
```hs
newtype Parser a = Parser { runParser :: String -> Maybe (a,String) }
```

The idea is that a value of type `Parser a` is something that takes a
string as input, and tries to parse a prefix of the input as a value
of type a.  If it succeeds, it returns `Just` a value of type
`(a,String)`, and otherwise it returns `Nothing`.

Or in other words, adapting a poem by Graham Hutton,

> A parser for things

> Is a function from strings

> To maybe a pair

> Of a thing and a string!

This module exports a pair of parsers

```hs
parseLExp :: Parser LExp
parseCmd :: Parser Cmd
```

which you can invoke by calling `runParser`.
To understand *how* these work, in addition to reading through the code and comments, you can read Chapter 13 of Hutton's _Programming in Haskell_, 2nd edition (available in the BCX library), or watch the video Hutton produced for Computerphile [on functional parsing](https://www.youtube.com/watch?v=dDtZLm7HIJs).

Although the parser is already functional, you may want to eventually adapt it to implement syntactic extensions to the interpreter.

<hr>

<a name="Subst"></a>

## Subst <span style="color:blue">(for you to implement)</span>

It is suggested that you complete this module to export (at least) one function

```hs
module Subst (subst) where
```

of the following type:

```hs
subst :: (LExp,Var) -> LExp -> LExp
```

meeting the following specification: `subst (d,x) e` should compute the expression $e[d/x]$ given by the **capture-avoiding substitution** of $d$ for the variable $x$ in $e$.

The formal definition of capture-avoiding substitution $e[d/x]$ may be found on p.16 of Selinger's notes, and is copied below (in slightly different notation):

$$\begin{align*}
x[d/x] &= d \\
y[d/x] &= y & \text{if }x\ne y \\
(e_1\ e_2)[d/x] &= (e_1[d/x])\ (e_2[d/x]) \\
(\lambda x.e')[d/x] &= \lambda x.e'  \\
(\lambda y.e')[d/x] &= \lambda y.(e'[d/x]) & \text{if }x\ne y\text{ and }y\notin free(d) \\
(\lambda y.e')[d/x] &= \lambda z.(e'\{z/y\}[d/x]) & \text{if }x\ne y\text{ and }y\in free(d)\text{ and }z\text{ fresh}
\end{align*} $$

The definition of $e[d/x]$ looks a bit complicated because there are several cases we need to consider, depending on the form of the expression $e$ being substituted into.
In particular, if $e$ is a lambda abstraction, there are three cases to consider:

1. $e = \lambda x.e'$ is a lambda abstraction binding the variable $x$: in this case, the variable $x$ is "shadowed" by the abstraction, and we return the abstraction unchanged.  As an example of this case, we have that $(x(\lambda xy.x))[d/x] = d(\lambda xy.x)$, and not $d(\lambda xy.d)$.
2. $e = \lambda y.e'$ is a lambda abstraction binding a distinct variable $y$ that is not in the free variables of $d$: then we can safely substitute into the body of the abstraction and abstract the result. As an example of this case, we have that $(\lambda y.x\ y)[(\lambda a.a)/x] = \lambda y.(\lambda a.a)\ y$.
3. $e = \lambda y.e'$ is a lambda abstraction binding a distinct variable $y$ that *is* free in $d$: here is where we have to avoid "capturing" the free variable of $d$, which we achieve by alpha-converting the lambda abstraction to use a fresh variable $z$ (the notation $e'\{z/y\}$ means "swap $z$ for $y$ in $e'$"). As an example of this case, we have that $(\lambda y.x\ y)[(\lambda a.y\ a)/x] = \lambda z.(\lambda a.y\ a)\ z$ (which has one free variable $y$), and not $\lambda y.(\lambda a.y\ a)\ y$ (which has no free variables).

To complete the function,

```hs
subst (d,x) e = undefined
```

you basically have to translate the formal definition of capture-avoiding substitution given above into Haskell code.
It's very easy to make a bug, so do it carefully!

You also have to decide how to compute the "fresh" variable $z$ used in the definition of $(\lambda y.e')[d/x]$ in the case that $x\ne y$ and $y$ is in the free variables of $d$.
Since we are representing variables as strings, one possible approach would be to collect the names of all the free variables of $e'$ and $d$ together with the variable $x$, and define a new string that comes lexicographically later than all of them (e.g., by choosing the maximum and adding a prime symbol `'`).
An alternative approach would be to name variables using a counter that is incremented every time you create a fresh variable &mdash; you are free to try this, but note that since you are implementing this in Haskell you will have to modify the type of `subst` to allow it to use side-effects (e.g., by using the State monad `subst :: (LExp,Var) -> LExp -> State Int LExp`).

<hr>

<a name="Eval"></a>

## Eval <span style="color:blue">(for you to implement)</span>

It is suggested that you complete this module to export (at least) one function

```hs
module Eval (normalize) where
```

of the following type:

```hs
normalize :: LExp -> LExp
```

meeting the following specification: `normalize e` should compute the **beta-normal form** of the expression $e$, if one exists, and otherwise it is allowed to not terminate.

Recall that an expression is in beta-normal form if it has no sub-expressions of the form $(\lambda x.e)(d)$.
So to normalize an expression, we can pick a sub-expression of the form $(\lambda x.e)(d)$, perform a beta-reduction to replace it by the capture-avoiding substitution $e[d/x]$, and repeat the process.

Given an expression, there are many ways one could go about trying to compute its beta-normal form, but one strategy that is guaranteed to always find the beta-normal form if it exists is called **leftmost outermost** (a.k.a. _normal order_) reduction: locate the beta-redex $(\lambda x.e)(d)$ that is furthest to the left and closest to the root of the expression, perform a beta-reduction

$$ (\lambda x.e)(d) \to_\beta e[d/x] $$

using capture-avoiding substitution, and repeat the process until there are no more beta-redices in the expression (or no more stars in the universe, whichever comes first).

What follows is a suggested way of implementing `normalize` to perform leftmost outermost reduction, with a template that is already provided in Eval.hs, although you are free to implement it any way you want.
The suggested approach is based on the so-called ["zipper"](https://en.wikipedia.org/wiki/Zipper_(data_structure)) technique in functional programming, which was also illustrated in the [solution set for Lab 5](https://moodle.polytechnique.fr/pluginfile.php/517053/mod_resource/content/2/Lab5Sols.hs), in the third and final approach to writing the Rémy generator (see `genTree_zipper` and preceding code).

To begin, we define a data type of *one-hole contexts* for lambda expressions:

```hs
data LExpCxt = Hole | A'1 LExpCxt LExp | A'2 LExp LExpCxt | L' Var LExpCxt
  deriving (Show,Eq)
```

The idea is that a one-hole context describes a lambda-expression with a "hole" into which one can plug another lambda-expression, as we will see further below.
Formally, the operation of plugging a one-hole context with an expression is defined as follows:
```hs
plug :: LExpCxt -> LExp -> LExp
plug Hole       d = d
plug (A'1 c e2) d = plug c (A d e2)
plug (A'2 e1 c) d = plug c (A e1 d)
plug (L' x c)   d = plug c (L x d)
```

Now, the idea is that we can represent a "pointer" to a sub-expression of an expression e as a pair (c,d) of a one-hole context c and an expression d such that `e = plug c d`.
For example, consider the lambda expression $e = \lambda x.x\ y$, which has four sub-expressions:

1. $\lambda x.x\ y$
2. $x\ y$
3. $x$
4. $y$

Now let's place the sub-expressions in brackets and include the surrounding context:

1. $[\lambda x.x\ y]$
2. $\lambda x.[x\ y]$
3. $\lambda x.[x]\ y$
4. $\lambda x.x\ [y]$

Finally, let's split up the sub-expression and its surrounding one-hole context into a pair, using brackets $[]$ to indicate the hole:

1. $([], \lambda x.x\ y)$
2. $(\lambda x.[],x\ y)$
3. $(\lambda x.[]\ y,x)$
4. $(\lambda x.x\ [],y)$

These pairs can in a sense be seen as pointers to the corresponding sub-expressions.

In Haskell, we introduce the following type of pointers (a.k.a. "zippers"):

```hs
type LExpPtr = (LExpCxt,LExp)
```

For instance, the examples above correspond to the following values of type `LExpPtr`:
```hs
ptr1 = (Hole, L x (A (V x) (V y)))
ptr2 = (L' x Hole, A (V x) (V y))
ptr3 = (A'1 (L' x Hole) (V y), V x)
ptr4 = (A'2 (V x) (L' x Hole), V y)
```
(Observe that the one-hole contexts are represented "inside-out", describing a path from the sub-expression to the root.)

With that by way of background, here is a suggested path to completing `normalize`:

1. Write a function `subexp :: LExp -> [LExpPtr]` that generates pointers to all subexpressions of a given expression, in a left-to-right, preorder traversal.  Under Haskell's lazy semantics, `subexp e` may be seen as a computation that non-deterministically focuses on a subexpression of e, trying the leftmost outermost subexpressions first.
*Hint: You can have a look at the function `subtree :: Bin a -> [BinFoc a]` in the Lab 5 solution set, which does the analogous thing for binary trees by generating pointers to subtrees in a left-to-right preorder traversal.*


2. Use `subexp` to write a function `redex :: LExp -> [LExpPtr]` that generates pointers to all beta-redices in a given expression, starting with the leftmost outermost redices.

3. Use `redex` to write a function `stepBeta :: LExp -> [LExp]` that non-deterministically performs a beta-reduction on the input expression, trying the leftmost outermost beta-reductions first.

4. Use `stepBeta` to write `normalize` by repeatedly performing leftmost outermost beta-reductions until you reach a normal form (or the universe collapses).

<hr>

<a name="MyLambda"></a>

## MyLambda <span style="color:purple">(a primitive version, for you to adapt)</span>

This file implements the top-level interface to the interpreter.  You
can compile it by running (for example)

```
$ ghc -O2 MyLambda
```

to build an executable called MyLambda.

Assuming that you have implemented `subst` and `normalize` correctly, then this version of
MyLambda will already be a working interpreter, except that the input and output use
the internal representation of lambda expressions and commands, rather than a human-friendly
syntax.
For example, a user session might look something like this:

```
$ ./MyLambda
> Let "zero" (L"f" (L"x" (V"x")))
> Let "id" (L"x" (V"x"))
> Eval (A (V"id") (V"zero"))
L "f" (L "x" (V "x"))
> Noop
> Quit
Goodbye.
```

Your tasks are to do the following inside the code for `repl`:

1. Replace the call to `print u` by an appropriate invocation of the
   pretty-printer (module PrettyExpr), to produce output in a
   human-friendly format.

2. Replace the call to `read line` by an appropriate invocation of the
   parser (module Parser), to read input in a human-friendly format,
   dealing appropriately with any parse errors.

Once you've done that, and again assuming you've implemented `subst` and `normalize`
correctly, you will have a fully functional interpreter!
You should be able to reproduce the [transcript above](#quick), for example.

<a name="extensions"></a>

# Possible extensions

Once you've implemented the basic functionality of the interpreter completely and correctly,
there is scope for many possible extensions.
Some suggestions are listed below &mdash; you can implement any number of these, or any
other idea that you have.

## Showing reduction steps

Add an option for showing steps of beta-reduction to reach the normal form.
For example, an interaction might look something like this:

```
> :set +steps
> succ one
succ one
---> \f.\x.f ((\f.\x.f x) f x)
---> \f.\x.f ((\x.f x) x)
---> \f.\x.f (f x)
> 
```

Note that you will need to modify the Eval module to export some additional function besides `normalize`,
which you can then call from `repl`.

## Different evaluation strategies

Add an option for selecting different evaluation strategies, such as
*applicative order* (where the argument of an application is
normalized before the function), or *random evaluation* (where
beta-redices are chosen uniformly at random).  Compare these with
normal order (= leftmost outermost) reduction on some more
computationally intensive examples (e.g., computing Fibonacci numbers,
the factorial function, the Collatz sequence, ...), and describe your
results.

## Loading definitions from a file

Add support for loading definitions of lambda expressions from a file.
For example, suppose the file `church.lam` contains some definitions related to Church-encoded booleans...
```
true = \x.\y.x
false = \x.\y.y
not = \b.b false true
and = \b1.\b2.b1 b2 false
or = \b1.\b2.b1 true b2
```
...then we would like to load and use them in the interpreter, maybe with something like the following syntax:
```
> :load church.lam
> or (not (and true false)) false
\x.\y.x
```

## Line-editing with history

Add support for editing the current line in the REPL using left/right arrow keys, backspace, etc.,
as well as support for navigating the history of commands using up/down arrow keys.
Note that to do this you will need to replace the call to `getLine` in `repl` by appropriate
processing of raw keyboard input, as described in [this Stackoverflow answer](https://stackoverflow.com/a/38553473).

## Syntax extensions

Modify the parser to support alternative syntax or syntactic abbreviations.
For example, you could add support for abbreviating a nested sequence of lambdas like 
`\f.\x.\y.f y x` by `\f x y . f y x`, or even the Haskell-like syntax `\f x y -> f y x`.

## Type-checking

Integrate the interpreter with the bidirectional type checker you wrote for [Lab 4](../Labs/Lab4.html)!

## Anything else

Feel free to ask me for feedback in advance if you have an idea for a possible extension
to implement.

# Final remarks #

* Submission of the final mini-project is done via Moodle, and should take the form
  of a zip file containing your code as well as a `README.md` file describing its
  global structure.  Only one person from each team needs to make the Moodle submission.

* Needless to say you should submit working Haskell code.
  In particular, it should be possible to compile your code by running
  `ghc -O2 MyLambda.hs` on the lab machines.  You can feel free to import
  anything from [the standard library](http://hackage.haskell.org/package/base),
  but if you want to use other external libraries please write me
  first to check this is okay.

* Please let me know if you run into any issues, at any stage.

