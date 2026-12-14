# CSE301: Functional Programming #

## Course description ##

In this course, we will study functional programming, and will learn
how to take advantage of the features of modern typed functional
programming languages. We will study in depth the notions of algebraic
data types, higher-order functions, polymorphism, and
side-effects. The practice sessions will be done in Haskell, but
concepts presented in the course can be applied in many other
languages such as OCaml, SML or Python.

Prerequisites: CSE201 and CSE203

## General information ##

Fall 2022 Schedule:

* Lab: Mondays 15h30-17h30 (salle info 35)
* Lecture: Wednesdays 14h15-15h45 (PC nᵒ 03 the first two weeks, then Salle nᵒ 66 from 21 September)

Instructor: [Noam Zeilberger](https://www.lix.polytechnique.fr/Labo/Noam.ZEILBERGER/), `noam.zeilberger@polytechnique.edu`, 2052 Bât. Alan Turing

[Labs](#labs) [Lectures](#lectures)

---

## Assessment ##

Your grade is computed based on:

* six formative assignments (24% = 6 x 4%)

* one assessed in-class exam (20%)

* a final project (36%)

* participation (20%)

where regularly asking questions during labs or lectures will earn you
full credit for participation.

The formative assignments are meant purely for learning, and you will
receive full credit so long as you make a reasonable attempt at
completing them during or after the lab.  Collaboration on formative
assignments is also allowed and encouraged, although you should 
understand everything that you submit and acknowledge your collaborators.

There will also be a small final project on a topic to be announced.
Working in pairs is possible for the final project, with prior
approval.

## Getting up and running with Haskell ##

The [Glasgow Haskell Compiler](https://www.haskell.org/ghc/) (GHC) is
an open source compiler and interpreter for Haskell.
It includes the following programs that may be run from the command line:

* `ghci`: the [interpreter](https://en.wikipedia.org/wiki/Interpreter_(computing)).  The main way of interacting
  with the interpreter is to enter Haskell expressions at the `> `
  prompt, which will then be evaluated and printed.  There are many
  other more specialized commands; for example, two important
  ones are [`:load`](https://downloads.haskell.org/ghc/latest/docs/html/users_guide/ghci.html#ghci-cmd-:load) (or `:l`)
  for loading a file, and [`:type`](https://downloads.haskell.org/ghc/latest/docs/html/users_guide/ghci.html#ghci-cmd-:load) (or `:t`)
  to find out the type of an expression.
  
* `ghc`: the [compiler](https://en.wikipedia.org/wiki/Compiler).  You can use this to produce stand-alone
  executables from Haskell source.
  
* `runghc` (or `runhaskell`).  This allows you to run Haskell programs
  *without* having to compile them first.

Documentation on all of these programs and more is available at the [GHC User's
Guide](https://downloads.haskell.org/ghc/latest/docs/html/users_guide/index.html).

GHC 8.8.4 should be already installed on the [lab machines](https://portail.polytechnique.edu/dsi/salles-informatiques).
You can verify this by running
```
$ ghc --version
```
in a terminal.  We will be using the interpreter `ghci` more often than the compiler `ghc`.
You can run it as follows:
```
$ ghci
GHCi, version 8.8.4: https://www.haskell.org/ghc/  :? for help
Prelude> 
```

To install GHC for yourself (e.g., on your laptop), the easiest
approach may be to use [ghcup](https://www.haskell.org/ghcup/).  In
addition to installing GHC, ghcup will also install the
[Cabal](https://www.haskell.org/cabal/) library manager and build
system, and optionally
[Stack](https://docs.haskellstack.org/en/stable/README/), which is a
newer tool for developing Haskell projects.

In any case, make sure that you install a stable release of GHC,
version 8.8.4 or higher.

## Lecture notes, textbooks, and online resources ##

Whereas labs are designed to provide more practical programming
experience, lectures cover the theoretical foundations of functional
programming.  Lecture notes will be made available after each
lecture, linked to below on this page.  (Do not expect the lecture notes
to be an exact transcript of what happened during lecture &mdash; they may
sometimes go into more depth on topics we did not have time to cover during
lecture, or vice versa. Of course you are welcome to also take your own notes!)

Although there is no course textbook, the following books may be helpful
to complement the lectures:

* [Programming in Haskell, 2nd edition](http://www.cs.nott.ac.uk/~pszgmh/pih.html) by Graham Hutton.

* [Thinking Functionally with Haskell](https://www.cs.ox.ac.uk/publications/books/functional/) by Richard Bird.

Copies of both books are available on reserve at the [Bibliothèque Centrale](https://www.polytechnique.edu/bibliotheque/fr).
(The [book webpage](http://www.cs.nott.ac.uk/~pszgmh/pih.html) for *Programming in Haskell* also provides links to slides and videos based on Hutton's Functional Programming course at Nottingham University.)

There are also several good books on Haskell that are freely available online:

* [Learn you a Haskell for Great Good!](http://learnyouahaskell.com/) A colorful introduction to the language.

* [Haskell WikiBook](https://en.wikibooks.org/wiki/Haskell). Includes a Beginner's Track as well as an Advanced Track with lots of more advanced material.

* [Real World Haskell](http://book.realworldhaskell.org/read/). Includes extended examples of practical applications.

You may also find these links useful:

* [hoogle](https://hoogle.haskell.org/): like Google but for Haskell.
* Stephen Diehl's [What I wish knew when learning Haskell](http://dev.stephendiehl.com/hask/) contains lots of practical tips.

Finally, if you enjoy this course and want to go further, you may be interested in the course [INF551](http://www.lix.polytechnique.fr/Labo/Samuel.Mimram/teaching/INF551/) taught by Samuel Mimram, and the associated [book](http://www.lix.polytechnique.fr/Labo/Samuel.Mimram/teaching/INF551/course.pdf).

---

<a name="labs"></a>

## Labs ##

* 05/09/2022 [Lab 1](Labs/Lab1.html) (formative): getting started with Haskell
* 12/09/2022 [Lab 2](Labs/Lab2.html) (formative): first-order data types
* 19/09/2022 [Lab 3](Labs/Lab3.html) (formative): higher-order functions and type classes
* 26/09/2022 [Lab 4](Labs/Lab4.html) (formative): lambda calculus and propositions-as-types
* 03/10/2022 [Lab 5](Labs/Lab5.html) (formative): side-effects and monads
* 10/10/2022 [Lab 6](Labs/Lab6.html) (formative): laziness and infinite objects
* 17/10/2022 Lab 7: introducing the [mini-project](Project/Project.html)

---

<a name="lectures"></a>

## Lectures ##

(The schedule of topics is provisional and subject to change.)

* 05/09/2022 Lecture 0: Introduction to functional programming [(slides)](Slides/IntroSlides.pdf) [(notes)](Notes/IntroNotes.pdf) [(code)](Code/IntroCode.hs)
* 07/09/2022 Lecture 1: First-order data types [(slides)](Slides/DataSlides.pdf) [(notes)](Notes/DataNotes.pdf) [(code)](Code/DataCode.hs)
* 14/09/2022 Lecture 2: Higher-order functions and type classes [(slides)](Slides/HOSlides.pdf) [(notes)](Notes/HONotes.pdf) [(code)](Code/HOCode.hs)
* 21/09/2022 Lecture 3: Lambda calculus and propositions-as-types [(slides)](Slides/LambdaSlides.pdf) [(Peter Selinger's Lecture Notes on the Lambda Calculus)](https://arxiv.org/pdf/0804.3434.pdf) [(George Kaye's λ-term visualiser)](https://www.georgejkaye.com/lamviz/visualiser/)
* 28/09/2022 Lecture 4: Side-effects and monads [(slides)](Slides/EffectsSlides.pdf) [(code)](Code/EffectsCode.hs) [(agda code from the start of class)](Code/TypedChurch.agda)
* 05/10/2022 Lecture 5: Lazy evaluation and infinite objects [(slides)](Slides/LazySlides.pdf) [(code)](Code/LazyCode.hs)
* 12/10/2022 Lecture 6: In-class exam
* 19/10/2022 Lecture 7: Derivatives of data types and zippers [(code from the start of class)](Code/Cursor.hs) (code from the middle of class can be found at the end of the [solution set for Lab 5](https://moodle.polytechnique.fr/pluginfile.php/517053/mod_resource/content/2/Lab5Sols.hs)) see also: [(Haskell Wikibook on Zippers)](https://en.wikibooks.org/wiki/Haskell/Zippers) [(Gérard Huet's "The Zipper")](https://www.st.cs.uni-saarland.de/edu/seminare/2005/advanced-fp/docs/huet-zipper.pdf) [(Conor McBride's "The Derivative of a Regular Type is its Type of One-Hole Contexts")](http://strictlypositive.org/diff.pdf)

