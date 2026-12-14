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

Fall 2023 Schedule:

* Lab: Mondays 15h30-17h30
* Lecture: Wednesdays 14h15-15h45

Instructors:

* [Noam Zeilberger](https://noamz.org/) (email: [noam.zeilberger@polytechnique.edu](mailto:noam.zeilberger@polytechnique.edu), office: 2052 Alan Turing Building)
* Théo Boury (email: [theo.boury@polytechnique.edu](mailto:theo.boury@polytechnique.edu))
* [Jill-Jênn Vie](https://jill-jenn.net/) (only on 4 September)

[Labs](#labs) [Lectures](#lectures) [Project](#project)

---

## Assessment ##

Your grade is computed based on:

* six formative assignments (24% = 6 x 4%)

* one assessed in-class exam (20%)

* a final project (36%)

* participation (20%)

where regularly asking questions during labs or lectures or on the Moodle Q & A forum will earn you
full credit for participation.  Attendance at labs is mandatory except
for medical reasons or with prior permission.  Attendance at lectures
is strongly encouraged.

The formative assignments are meant purely for learning, and you will
receive full credit so long as you make a reasonable attempt at
completing them.  Collaboration on formative assignments is also
allowed and encouraged, although you should understand everything that
you submit and acknowledge your collaborators (as well as any online
forums or tools such as ChatGPT).

The in-class exam will be during week 6, and will cover a selection of
the topics discussed in lectures and labs during weeks 1-5.
Note that it will be a paper exam, without access to computers.
(More information and sample questions will be provided closer to the date of the exam.)

The final project will be introduced during the last week of the
course, due after the holiday break.  Working in groups is
possible for the final project with prior approval. Each project group
will give a brief presentation, scheduled within the first two weeks
of November.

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

GHC 9.6.2 is already installed on the [lab machines](https://portail.polytechnique.edu/dsi/salles-informatiques).
You can verify this by running
```
$ ghc --version
```
in a terminal.  We will be using the interpreter `ghci` more often than the compiler `ghc`.
You can run it as follows:
```
$ ghci
GHCi, version 9.6.2: https://www.haskell.org/ghc/  :? for help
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
version 9.6.2 or higher.

## Lecture notes, textbooks, and online resources ##

Whereas labs are designed to provide more practical programming
experience, lectures cover the theoretical foundations of functional
programming.  I will attempt to provide [lecture notes](#lectures) reasonably
in advance of (or eventually after) the lectures, with the understanding
that they may not be an exact transcript of what happened during lecture,
and that I reserve the right to modify them at any point to incorporate
corrections/improvements/additions.  I will also post a copy of any
slides that I use, eventually incorporating bug fixes.  Of course you are
welcome to take your own notes during lectures!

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

* 04/09/2022 [Lab 1](Labs/Lab1/Lab1.html): getting started with Haskell
* 11/09/2022 [Lab 2](Labs/Lab2/Lab2.html): first-order data types
* 18/09/2022 [Lab 3](Labs/Lab3/Lab3.html): higher-order functions and type classes
* 25/09/2022 [Lab 4](Labs/Lab4/Lab4.html): lambda calculus and propositions-as-types
* 02/10/2022 [Lab 5](Labs/Lab5/Lab5.html): side-effects and monads
* 09/10/2022 [Lab 6](Labs/Lab6/Lab6.html): laziness and infinite objects
* 16/10/2022 Lab 7: working on the [final project](Project/README.html)

---

<a name="lectures"></a>

## Lectures ##

(The schedule of topics is provisional and subject to change.)

* 04/09/2022 Lecture 0: Introduction to functional programming [(slides)](Slides/IntroSlides.pdf) [(notes)](Notes/IntroNotes.pdf) [(code)](Code/IntroCode.hs)
* 06/09/2022 Lecture 1: First-order data types [(slides)](Slides/DataSlides.pdf) [(notes)](Notes/DataNotes.pdf) [(code)](Code/DataCode.hs)
* 13/09/2022 Lecture 2: Higher-order functions and type classes [(slides)](Slides/HOSlides.pdf) [(notes)](Notes/HONotes.pdf) [(code)](Code/HOCode.hs)
* 20/09/2022 Lecture 3: Lambda calculus and propositions-as-types [(slides)](Slides/LambdaSlides.pdf) [(Sections 1-4 and 6-9 of Peter Selinger's Lecture Notes on the Lambda Calculus)](https://arxiv.org/pdf/0804.3434.pdf) [(λ-term visualiser)](https://www.georgejkaye.com/lamviz/visualiser/) [(haskell code from the end of lecture)](Code/PolyChurch.hs) [(agda version)](Code/PolyChurch.agda)
* 27/09/2022 Lecture 4: Side-effects and monads [(slides)](Slides/EffectsSlides.pdf) [(code)](Code/EffectsCode.hs)
* 04/10/2022 Lecture 5: Lazy evaluation and infinite objects [(slides)](Slides/LazySlides.pdf) [(code)](Code/LazyCode.hs)
* 11/10/2022 Lecture 6: In-class exam
* 18/10/2022 Lecture 7: Derivatives of data types and zippers [(slides)](Slides/ZippersSlides.pdf) [(list zipper code)](Code/ListZipper.hs) (Rémy zipper code can be found at the end of the [solution set for Lab 5](https://moodle.polytechnique.fr/mod/resource/view.php?id=407792)) see also: [(Haskell Wikibook on Zippers)](https://en.wikibooks.org/wiki/Haskell/Zippers) [(Gérard Huet's "The Zipper")](https://www.st.cs.uni-saarland.de/edu/seminare/2005/advanced-fp/docs/huet-zipper.pdf) [(Conor McBride's "The Derivative of a Regular Type is its Type of One-Hole Contexts")](http://strictlypositive.org/diff.pdf)

---

<a name="project"></a>

## Project ##

This year's project is about writing [a text adventure game on and around trees](Project/README.html).
