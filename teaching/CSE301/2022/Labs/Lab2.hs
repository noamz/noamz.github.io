--- Proving exercises (from Lecture 1 notes)

-- Exercise 3.1
{-
   (This is an example of a multi-line comment, delimited by
   curly braces.)
-}

-- Exercise 3.2 (optional)

-- Exercise 3.3 (optional)

-- Exercise 3.4 (optional)

--- Programming exercises

-- Exercise 0a
doubleList :: [a] -> [a]
doubleList = undefined

-- Exercise 0b
firstDoubled :: Eq a => [a] -> Maybe a
firstDoubled = undefined

data Allergen = Nuts | Gluten | Soy | Dairy      deriving (Show, Eq)

type Recipe   = [Allergen]

type Name     = String
type Price    = Int
data Cupcake  = CC Name Recipe Price             deriving (Show,Eq)

r1, r2, r3, r4, r5 :: Recipe
r1 = [Gluten]
r2 = []
r3 = [Nuts]
r4 = [Dairy,Gluten]
r5 = [Soy]

onsale :: [Cupcake]
onsale = [CC "Chocolate Surprise" r1 200,
          CC "Lemon Mayhem" r2 150,
          CC "Peanut Butter Bliss" r3 150,
          CC "Yogurt Truly" r4 250,
          CC "Caramel Karma" r5 200]

-- Exercise 1a
priceRange :: Price -> Price -> [Cupcake] -> [Name]
priceRange = undefined

-- Exercise 1b
allergyFree :: [Allergen] -> [Cupcake] -> [Name]
allergyFree = undefined

type Tin = [Recipe]
data Spec = And Spec Spec | Or Spec Spec | Not Spec | HasCup Int Allergen  deriving (Show,Eq)

sampletin :: Tin
sampletin = [r3,r4,r2,r5]

-- Exercise 2a
checkSpec :: Spec -> Tin -> Bool
checkSpec = undefined

-- Exercise 2b (optional)
checkSpec' :: Spec -> Tin -> Maybe Bool
checkSpec' = undefined

data Tree a b = Leaf a | Node b [Tree a b]  deriving (Show,Eq)

texample :: Tree Char Integer
texample = Node 1 [Node 2 [Leaf 'a', Leaf 'b'], Node 3 [Leaf 'c', Leaf 'd', Leaf 'e'], Node 4 []]

bst :: Tree () Char
bst = Node 'c' [Node 'a' [Leaf (), Node 'b' [Leaf (), Leaf ()]], Node 'd' [Leaf (), Leaf ()]]

-- Exercise 3a
canopy :: Tree a b -> [a]
canopy = undefined

-- Exercise 3b (optional)
preorder :: Tree a b -> [Either a b]
preorder = undefined

-- Exercise 4
linearSort :: Ord a => [a] -> [a]
linearSort = undefined

-- Exercise 5a (optional)
counterexample :: [Int]
counterexample = undefined

data Bin = L | B Bin Bin  deriving (Show,Eq)

-- Exercise 5b (optional)
fromBin :: Bin -> [Int]
fromBin = undefined
toBin :: [Int] -> Maybe Bin
toBin = undefined

