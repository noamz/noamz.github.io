
both :: Bool -> Bool -> Bool
both False False = False
both False True  = False
both True  False = False
both True  True  = True

loop :: Int -> Bool
loop x = loop (x+1)

asInt :: Either Bool Int -> Int
asInt (Left b)  = if b then 1 else 0
asInt (Right n) = n

isBool :: Either Bool Int -> Bool
isBool (Left b)  = True
isBool (Right n) = False

data Both a b = Pair a b
  deriving (Show,Eq)

projFst :: Both a b -> a
projFst (Pair u v) = u
projSnd :: Both a b -> b
projSnd (Pair u v) = v

coerceTo :: Both a (Either b c) -> Either (Both a b) (Both a c)
coerceTo (Pair x (Left y))  = Left (Pair x y)
coerceTo (Pair x (Right y)) = Right (Pair x y)

coerceFrom :: Either (Both a b) (Both a c) -> Both a (Either b c)
coerceFrom (Left (Pair x y))  = Pair x (Left y)
coerceFrom (Right (Pair x y)) = Pair x (Right y)

data Unit = U
  deriving (Show,Eq)

data Zero

data List a = Nil | Cons a (List a)
  deriving (Show,Eq)

toList :: [a] -> List a
toList []     = Nil
toList (x:xs) = Cons x (toList xs)

fromList :: List a -> [a]
fromList Nil         = []
fromList (Cons x xs) = x : fromList xs

revacc :: [a] -> [a] -> [a]
revacc []     ys = ys
revacc (x:xs) ys = revacc xs (x:ys)

fib :: Integer -> Integer
fib n
  | n == 0 = 0
  | n == 1 = 1
  | n >= 2 = fib (n-1) + fib (n-2)

fibacc :: Integer -> Integer -> Integer -> Integer
fibacc n a b
  | n == 0 = a
  | n >= 1 = fibacc (n-1) b (a+b)

data BinTree a = Leaf | Node a (BinTree a) (BinTree a)
  deriving (Show,Eq)

t1, t2, t3 :: BinTree Int
t1 = Node 2 (Node 1 Leaf Leaf) (Node 3 Leaf (Node 4 Leaf Leaf))
t2 = Node 3 (Node 1 Leaf (Node 2 Leaf Leaf)) (Node 4 Leaf Leaf)
t3 = Node 1 Leaf (Node 2 Leaf (Node 3 Leaf (Node 4 Leaf Leaf)))

nodes :: BinTree a -> Int
nodes Leaf           = 0
nodes (Node _ tL tR) = 1 + nodes tL + nodes tR

leaves :: BinTree a -> Int
leaves Leaf           = 1
leaves (Node _ tL tR) = leaves tL + leaves tR

height :: BinTree a -> Int
height Leaf           = 0
height (Node _ tL tR) = 1 + max (height tL) (height tR)

mirror :: BinTree a -> BinTree a
mirror Leaf           = Leaf
mirror (Node x tL tR) = Node x (mirror tR) (mirror tL)

data UniBin a = ULeaf a
              | Node1 (UniBin a)
              | Node2 (UniBin a) (UniBin a)
