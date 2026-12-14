
{-# OPTIONS_GHC -Wno-x-partial #-}
import System.IO

class Cursor cur where
  cursor :: [a] -> cur a      -- create cursor to head
  value :: cur a -> a         -- return value at cursor
  list :: cur a -> [a]        -- return underlying list
  movL :: cur a -> cur a      -- move cursor left
  movR :: cur a -> cur a      -- move cursor right
  ovw :: a -> cur a -> cur a  -- set new value at cursor
  bks :: cur a -> cur a       -- remove item to left
  ins :: a -> cur a -> cur a  -- insert new item to left

newtype NaiveCursor a = NC ([a],Int)

instance Cursor NaiveCursor where
  cursor xs = NC (xs,0)
  value (NC (xs,i)) = xs !! i
  list (NC (xs,_)) = xs
  movL (NC (xs,i)) = NC (xs,i-1)
  movR (NC (xs,i)) = NC (xs,i+1)
  ovw y (NC (xs,i)) =
    NC (take i xs ++ [y] ++ drop (i+1) xs,i)
  bks (NC (xs,i)) =
    NC (take (i-1) xs ++ drop i xs,i-1)
  ins y (NC (xs,i)) =
    NC (take i xs ++ [y] ++ drop i xs,i+1)

newtype ListZip a = LZ ([a],a,[a])   deriving Show

instance Cursor ListZip where
  cursor xs = LZ ([],head xs,tail xs)
  value (LZ (ls,x,rs)) = x
  list (LZ (ls,x,rs)) = reverse ls ++ [x] ++ rs
  
  movL (LZ (l:ls,x,rs)) = LZ (ls,l,x:rs)
  movR (LZ (ls,x,r:rs)) = LZ (x:ls,r,rs)
  
  ovw y (LZ (ls,x,rs)) = LZ (ls,y,rs)
  bks (LZ (_:ls,x,rs)) = LZ (ls,x,rs)
  ins y (LZ (ls,x,rs)) = LZ (y:ls,x,rs)

main :: IO ()
main = go init
  where
    init :: ListZip Char
    init = cursor "HELLO WORLD!"
    
    go p = do
      putStrLn ("Current state: " ++ show p)
      putStr "Action? " >> hFlush stdout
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

data Bin a = L a | B (Bin a) (Bin a)

data BinCxt a = Hole
              | B0 (BinCxt a) (Bin a)
              | B1 (Bin a) (BinCxt a)

plug :: BinCxt a -> Bin a -> Bin a
plug Hole      t = t
plug (B0 c t2) t = plug c (B t t2)
plug (B1 t1 c) t = plug c (B t1 t)

type BinZip a = (BinCxt a,Bin a)

go_left :: BinZip a -> Maybe (BinZip a)
go_left (c,B t1 t2) = Just (B0 c t2,t1)
go_left (c,L _)     = Nothing

go_right :: BinZip a -> Maybe (BinZip a)
go_right (c,B t1 t2) = Just (B1 t1 c,t2)
go_right (c,L _)     = Nothing

go_down :: BinZip a -> Maybe (BinZip a)
go_down (B0 c t2,t) = Just (c,B t t2)
go_down (B1 t1 c,t) = Just (c,B t1 t)
go_down (Hole,t)    = Nothing

graft_left, graft_right :: Bin a -> BinZip a -> BinZip a
graft_left  g (c,t) = (c,B g t)
graft_right g (c,t) = (c,B t g)        

type Square a = (a, a)        

data SquareCxt a = LSq a | RSq a

plugSquare :: SquareCxt a -> a -> Square a
plugSquare (LSq y) v = (v,y)
plugSquare (RSq x) v = (x,v)

type Cube a = (a, a, a)

data CubeCxt a = LCu a a | MCu a a | RCu a a

plugCube :: CubeCxt a -> a -> Cube a
plugCube (LCu y z) v = (v,y,z)
plugCube (MCu x z) v = (x,v,z)
plugCube (RCu x y) v = (x,y,v)

data List a = Nil | Cons a (List a)

data ListCxt a = Stop (List a) | Step a (ListCxt a) 
