
twice :: (a -> a) -> a -> a
twice f x = f (f x)

asInt  = either (\b -> if b then 1 else 0) (\n -> n)
isBool = either (\b -> True) (\n -> False)

mapAddOne :: [Integer] -> [Integer]

mapSquare :: [Integer] -> [Integer]

mapLength :: [[a]] -> [Int]

mapAddOne = map (1+)
mapSquare = map (\n -> n*n)
mapLength = map length

dupl :: (a -> a -> b) -> (a -> b)
dupl f x = f x x

data BinTree a = Leaf | Node a (BinTree a) (BinTree a)
  deriving (Show,Eq)

mapBT :: (a -> b) -> BinTree a -> BinTree b
mapBT f Leaf           = Leaf
mapBT f (Node x tL tR) = Node (f x) (mapBT f tL) (mapBT f tR)

foldBT :: b -> (a -> b -> b -> b) -> BinTree a -> b
foldBT v f Leaf           = v
foldBT v f (Node x tL tR) = f x (foldBT v f tL) (foldBT v f tR)

nodes =  foldBT 0 (\x m n -> 1 + m + n)
leaves = foldBT 1 (\x m n -> m + n)
height = foldBT 0 (\x m n -> 1 + max m n)
mirror = foldBT Leaf (\x tL' tR' -> Node x tR' tL')

lookupHO :: (a -> a -> Bool) -> a -> [(a,b)] -> Maybe b
lookupHO eq k []           = Nothing
lookupHO eq k ((k',v):kvs)
  | eq k k'           = Just v
  | otherwise         = lookupHO eq k kvs

newtype Int10 = I10 Int

instance Eq Int10 where
  I10 x == I10 y = (mod x 10 == mod y 10)
