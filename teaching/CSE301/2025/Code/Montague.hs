-- For more, see:
-- 
-- - Richard Montague, "The Proper Treatment of Quantification in Ordinary English"
-- - SEP entry on Montague Semantics (https://plato.stanford.edu/entries/montague-semantics/)
-- - Chris Barker, "Continuations in Natural Language" (https://cb125.github.io/Papers/barker-cw.pdf)

data S = S NP VP        deriving (Show,Eq)
data NP = Alice | Bob
        | Everyone | Someone
        deriving (Show,Eq)
data VP = VP TV NP       deriving (Show,Eq)
data TV = Likes          deriving (Show,Eq)

sentence1 = S Bob (VP Likes Alice)
sentence2 = S Alice (VP Likes Bob)
sentence3 = S Everyone (VP Likes Alice)
sentence4 = S Someone (VP Likes Alice)
sentence5 = S Alice (VP Likes Someone)
sentence6 = S Everyone (VP Likes Someone)

type Person = String

people :: [Person]
people = ["Alice","Bob"]

meaningS :: S -> Bool
meaningS (S np vp) = (meaningNP np) (meaningVP vp)

meaningNP :: NP -> (Person -> Bool) -> Bool
meaningNP Alice     k = k "Alice"
meaningNP Bob       k = k "Bob"
meaningNP Everyone  k = all k people
meaningNP Someone   k = any k people
  
meaningVP :: VP -> (Person -> Bool)
meaningVP (VP tv np) x = meaningNP np (meaningTV tv x)

meaningTV :: TV -> Person -> Person -> Bool
meaningTV Likes "Bob" "Alice" = True
meaningTV Likes "Alice" "Bob" = True
meaningTV Likes _     _       = False

