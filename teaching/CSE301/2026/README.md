# CSE301 / CSC_3F001_EP: Functional Programming #

## Course description ##

This course gives a theoretical and practical introduction to functional programming in modern strongly typed languages. We will study in depth the notions of algebraic data types, higher-order functions, polymorphism, and side-effects. Projects are realized in Haskell, but concepts presented in the course can be applied in many other languages including OCaml and Python.

Prerequisites: CSE201 and CSE203

## General information ##

Fall 2026 Schedule:

* Lecture: Wednesdays 14h15-15h45 (9 September - 21 October), in BEM-4007
* Lab: Mondays 15h30-17h30 (7 September - 19 October), in Salles Info 30 & 31 <b>(except for first 30 minutes on 7 September, in Salle 66)</b>

Instructors:

* [Noam Zeilberger](https://noamz.org/) (email: [noam.zeilberger@polytechnique.edu](mailto:noam.zeilberger@polytechnique.edu), office: 2052 Alan Turing Building)
* Lydia Bakiri (email: [lydia.bakiri@polytechnique.edu](mailto:lydia.bakiri@polytechnique.edu))

[Labs](#labs) [Lectures](#lectures) [Project](#project)

---

## Assessment and lab exercises ##

Your grade is computed based on:

* a final exam (50%)

* a final project (40%)

* participation (10%)

The final exam will be a two-hour on paper exam with both theoretical
questions and programming problems, held during exam week.  The final
project will require you, working in a group of 2 or 3, to write and
explain some more significant functional code on a topic that will be
introduced later in the semester.  The project will be due after the
holiday break, and each group will give a presentation to be
scheduled in November.

Lab exercises are ungraded, but failure to engage actively during
the labs can contributely negatively to your participation grade &mdash;
conversely, regularly asking questions during labs and lectures can
contribute positively to your participation grade, and more importantly
contribute positively to your experience of the course.

For most of the lab exercises, the code that we expect you to write is
short but not necessarily easy to find.  Use of AI tools to complete
the exercises during the labs is strongly discouraged, as this
prevents you from thinking about the problems and trying to find your
own solutions.  Learning sometimes requires struggling.
You may be interested in reading [Professor Brent Yorgey's letter to his students](http://ozark.hendrix.edu/~yorgey/forest/00FD/index.xml) and his [statement on LLMs](http://ozark.hendrix.edu/~yorgey/forest/009L/index.xml).


## Getting up and running with Haskell ##

The [Glasgow Haskell Compiler](https://www.haskell.org/ghc/) (GHC) is
an open source compiler and interpreter for Haskell.
It includes the following programs that may be run from the command line:

* `ghci`: the [interpreter](https://en.wikipedia.org/wiki/Interpreter_(computing)).  The main way of interacting
  with the interpreter is to enter Haskell expressions at the `> `
  prompt, which will then be evaluated and printed.  Here is an example:
  ```
  > 2 + 2
  4
  > let x = 2 in x + x
  4
  ```
  There are many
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

GHC 9.6.6 is already installed on the [lab machines](https://portail.polytechnique.edu/dsi/salles-informatiques).
You can verify this by running
```
$ ghc --version
```
in a terminal.  We will be using the interpreter `ghci` more often than the compiler `ghc`.
You can run it as follows:
```
$ ghci
GHCi, version 9.6.6: https://www.haskell.org/ghc/  :? for help
ghci> 
```

To install GHC for yourself (e.g., on your laptop), visit 
[Haskell downloads](https://www.haskell.org/downloads/).

In any case, make sure that you install a stable release of GHC,
version 9.6.6 or higher.

You will also need some editor to edit Haskell source files.
(VS Code is a popular choice, personally I use Emacs.)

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

The search engine [Hoogle](https://hoogle.haskell.org/) allows you to search for functions in the Haskell library by entering their type.

Finally, if you enjoy this course and want to go further, you may be interested in:

* Samuel Mimram's [graduate course](https://www.lix.polytechnique.fr/Labo/Samuel.Mimram/teaching/INF551/) and associated book [Program = Proof](http://www.lix.polytechnique.fr/Labo/Samuel.Mimram/teaching/INF551/course.pdf), which works all the way up to an introduction to homotopy type theory.

* David Thrane Christiansen's introduction to [Functional Programming in Lean](https://lean-lang.org/functional_programming_in_lean/), which is a dependently typed functional programming language and proof assistant of increasing popularity in the mathematics community.

* [Algorithm Design with Haskell](https://www.cs.ox.ac.uk/publications/books/adwh/) by Richard Bird and Jeremy Gibbons, which goes deep into the design, implementation, and analysis of various classical algorithms from a functional programming perspective.

---

<a name="labs"></a>

## Labs ##

Since the first lab is scheduled before the first lecture, lab exercises are staggered over two weeks,
and you should try to complete the "non-optional" exercises by the end of the lab following the associated lecture.

* 07 Sep [[Lab 0](Labs/Lab0/Lab0.html)]: getting started with Haskell
* 07 Sep & 14 Sep [[Lab 1](Labs/Lab1/Lab1.html)]: first-order data types
* 14 Sep & 21 Sep [[Lab 2](Labs/Lab2/Lab2.html)]: higher-order functions and type classes
* 21 Sep & 28 Sep [[Lab 3](Labs/Lab3/Lab3.html)]: lambda calculus and typing
* 28 Sep & 05 Oct [[Lab 4](Labs/Lab4/Lab4.html)]: side-effects and monads
* 05 Oct & 12 Oct [[Lab 5](Labs/Lab5/Lab5.html)]: laziness and infinite objects
* 12 Oct & 19 Oct [Lab 6]: working on [Lab 5](Labs/Lab5/Lab5.html) and on the [final project](Project/README.html).
* 19 Oct [Lab 7]: working on the [final project](Project/README.html).

---

<a name="lectures"></a>

## Lectures ##

* 07/09/2026 Lecture 0: Introduction to functional programming [(slides)](Slides/IntroSlides.pdf) [(notes)](Notes/IntroNotes.pdf) [(code)](Code/IntroCode.hs)
* 09/09/2026 Lecture 1: First-order data types [(slides)](Slides/DataSlides.pdf) [(notes)](Notes/DataNotes.pdf) [(code)](Code/DataCode.hs)
* 16/09/2026 Lecture 2: Higher-order functions and type classes [(slides)](Slides/HOSlides.pdf) [(notes)](Notes/HONotes.pdf) [(code)](Code/HOCode.hs)
* 23/09/2026 Lecture 3: Lambda calculus and typing [(slides)](Slides/LambdaSlides.pdf) [(notes)](Notes/LambdaNotes.pdf) see also: [(Peter Selinger's Lecture Notes on the Lambda Calculus)](https://arxiv.org/pdf/0804.3434.pdf) [(George Kaye's λ-term visualiser)](https://www.georgejkaye.com/lamviz/visualiser/)
* 30/09/2026 Lecture 4: Side-effects and monads [(slides)](Slides/EffectsSlides.pdf) [(notes)](Notes/EffectsNotes.pdf) [(python code)](Code/effects.py) [(haskell code)](Code/EffectsCode.hs)
* 07/10/2026 Lecture 5: Introduction to category theory. Reading material: [Category Theory for Programming](https://arxiv.org/pdf/2209.01259) by Benedikt Ahrens and Kobe Wullaert
* 14/10/2026 Lecture 6: Lazy evaluation and infinite objects [(slides)](Slides/LazySlides.pdf) [(code)](Code/LazyCode.hs)
* 21/10/2026 Lecture 7: Derivatives of data types and zippers [(slides)](Slides/ZipperSlides.pdf) [(code)](Code/ZipperCode.hs) [(little turing machine simulator)](Code/bb5.hs) [(Haskell Wikibook on Zippers)](https://en.wikibooks.org/wiki/Haskell/Zippers) [(Gérard Huet's "The Zipper")](https://www.st.cs.uni-saarland.de/edu/seminare/2005/advanced-fp/docs/huet-zipper.pdf) [(Conor McBride's "The Derivative of a Regular Type is its Type of One-Hole Contexts")](http://strictlypositive.org/diff.pdf)

---

<a name="project"></a>

## Project ##

This year's project is to build [a natural language interface based on Lambek calculus](Project/README.html).

You can have a look at the project pages from previous years:

* 2025: [a natural language interface based on Lambek calculus](../2025/Project/README.html)
* 2024: [a text adventure game on and around trees](../2024/Project/README.html)
* 2023: [a text adventure game on and around trees](../2023/Project/README.html)
* 2022: [an interpreter for untyped lambda calculus](../2022/Project/Project.html)
* 2021: [a SAT solver](../2021/MySAT/README.html)
