import System.IO

-- Question: Can we represent a pointer to an item in the middle of a
-- list in Haskell, in a way that supports both efficient navigation
-- and editing?

-- Let's introduce a type class describing the operations that a "cursor"
-- into a list of values should support.

class Cursor cur where
  cursor :: [a] -> cur a       -- create a cursor to head of list
  value :: cur a -> a          -- return value at cursor
  list :: cur a -> [a]         -- return the underlying list
  movL :: cur a -> cur a       -- move the cursor to the left
  movR :: cur a -> cur a       -- move the cursor to the right
  ovw :: a -> cur a -> cur a   -- overwrite item with new value
  bks :: cur a -> cur a        -- remove the item to the left
  ins :: a -> cur a -> cur a   -- insert a new item to the left

-- Naive solution: store the index i of the element x = xs !! i.

newtype NaiveCursor a = NC ([a],Int) deriving (Show)

instance Cursor NaiveCursor where
  cursor xs = NC (xs,0)
  value (NC (xs,i)) = xs !! i
  list (NC (xs,_)) = xs
  
  movL (NC (xs,i)) = NC (xs,i-1)
  movR (NC (xs,i)) = NC (xs,i+1)
  
  ovw y (NC (xs,i)) = NC (take i xs ++ [y] ++ drop (i+1) xs,i)
  bks (NC (xs,i)) =
    NC (take (i-1) xs ++ [xs !! i] ++ drop (i+1) xs,i-1)
  ins y (NC (xs,i)) =
    NC (take i xs ++ [y,xs !! i] ++ drop (i+1) xs,i+1)

-- Problem: editing takes time O(n)!

-- Better solution: represent a pointer to an item in a list by the item
-- itself, paired with the lists of elements to its left and to its right.
-- (But we'll store the list of elements to the left in reverse.)
-- The pair of lists may be thought of as a "context" in which to plug the value.

-- This kind of data structure (one-hole context + value) is called a "zipper".

newtype ListZip a = LZ ([a],a,[a]) deriving (Show)

instance Cursor ListZip where
  cursor xs = LZ ([],head xs,tail xs)
  value (LZ (ls,x,rs)) = x
  list (LZ (ls,x,rs)) = reverse ls ++ [x] ++ rs
  
  movL (LZ (l:ls,x,rs)) = LZ (ls,l,x:rs)
  movR (LZ (ls,x,r:rs)) = LZ (x:ls,r,rs)
  
  ovw y (LZ (ls,x,rs)) = LZ (ls,y,rs)
  bks (LZ (_:ls,x,rs)) = LZ (ls,x,rs)
  ins y (LZ (ls,x,rs)) = LZ (y:ls,x,rs)

-- Now almost all of the operations are O(1)! (Other than list, which is O(n).)

-- Let's observe the zipper in action...
main :: IO ()
main = go init
  where
    init :: ListZip Char
    init = cursor "HELLO WORLD!"
    
    go p = do
      putStrLn ("Current state: " ++ show p)
      putStr "Action? "
      hFlush stdout
      action <- getLine
      case action !! 0 of
        'L' -> go (movL p)
        'R' -> go (movR p)
        'O' -> go (ovw (action !! 1) p)
        'B' -> go (bks p)
        'I' -> go (ins (action !! 1) p)
        'Q' -> do
          putStrLn ("Final result: " ++ list p)
          return ()
