-- we can represent a "pointer" into the middle of a list as a pair
-- of lists (ls,rs), where rs represents the elements to our right
-- and ls represents the elements to our left in reverse.
type ListPtr a = ([a],[a])

-- main loop
main :: IO ()
main = go ("","HELLO WORLD!")
  where
    go c = do
      putStrLn ("Current state: " ++ show c)
      putStr "Action? "
      action <- getLine
      case action !! 0 of
        'L' -> go (movL c)
        'R' -> go (movR c)
        'I' -> go (insR (action !! 1) c)
        'D' -> go (delR c)
        'B' -> go (delL c)
        'Q' -> do
          putStrLn ("Final result: " ++ done c)
          return ()

-- When we are done with a pointer, we can return the underlying list
done :: ListPtr a -> [a]
done (ls,rs) = reverse ls ++ rs

-- move one step to the left, unless already at left end
movL :: ListPtr a -> ListPtr a
movL (ls,rs) = if null ls then (ls,rs)
               else (tail ls,head ls:rs)

-- move one step to the right, unless already at right end
movR :: ListPtr a -> ListPtr a
movR (ls,rs) = if null rs then (ls,rs)
               else (head rs:ls,tail rs)

-- insert an element to the left
insL :: a -> ListPtr a -> ListPtr a
insL x (ls,rs) = (x:ls,rs)

-- insert an element to the right
insR :: a -> ListPtr a -> ListPtr a
insR x (ls,rs) = (ls,x:rs)

-- delete an element to the left, if there is one
delL :: ListPtr a -> ListPtr a
delL (ls,rs) = if null ls then (ls,rs) else (tail ls,rs)

-- delete an element to the right, if there is one
delR :: ListPtr a -> ListPtr a
delR (ls,rs) = if null rs then (ls,rs) else (ls,tail rs)
