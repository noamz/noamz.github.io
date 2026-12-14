
asInt  = either (\b -> if b then 1 else 0) (\n -> n)
isBool = either (\b -> True) (\n -> False)

mapAddOne :: [Integer] -> [Integer]
mapAddOne []     = []
mapAddOne (x:xs) = (1+x):mapAddOne xs

mapSquare :: [Integer] -> [Integer]
mapSquare []     = []
mapSquare (x:xs) = (x*x):mapSquare xs

mapLength :: [[a]] -> [Int]
mapLength []     = []
mapLength (x:xs) = length x:mapLength xs

dupl :: (a -> a -> b) -> (a -> b)
dupl f x = f x x

mapBT :: (a -> b) -> BinTree a -> BinTree b
mapBT f Leaf           = Leaf
mapBT f (Node x tL tR) = Node (f x)
                              (mapBT f tL) (mapBT f tR)

foldBT :: b -> (a -> b -> b -> b) -> BinTree a -> b
foldBT v f Leaf           = v
foldBT v f (Node x tL tR) =
        f x (foldBT v f tL) (foldBT v f tR)

nodes =  foldBT 0 (\x m n -> 1 + m + n)
leaves = foldBT 1 (\x m n -> m + n)
height = foldBT 0 (\x m n -> 1 + max m n)
mirror = foldBT Leaf (\x tL' tR' -> Node x tR' tL')

lookupHO :: (a -> a -> Bool) -> a -> [(a,b)] -> Maybe b
lookupHO eq k []           = Nothing
lookupHO eq k ((k',v):kvs)
  | eq k k'           = Just v
  | otherwise         = lookupHO eq k kvs
