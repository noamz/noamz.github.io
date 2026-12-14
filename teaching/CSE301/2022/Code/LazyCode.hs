
ack :: Integer -> Integer -> Integer
ack m n = if m == 0 then n+1
          else if n == 0 then ack (m-1) 1
          else ack (m-1) (ack m (n-1))

fibseq = 0 : 1 : zipWith (+) fibseq (tail fibseq)

fib n = fibseq !! n

nats,evens,odds :: [Integer]
nats = [0..]
evens = map (*2) nats
odds = map (+1) evens

nats',evens',odds' :: [Integer]
evens' = 0 : map (+1) odds'
odds'  = map (+1) evens'
nats'  = interleave evens' odds'
  where interleave (x:xs) ys = x : interleave ys xs

everyOther :: [a] -> [a]
everyOther (x:y:xs) = x:everyOther xs

evens'',odds'' :: [Integer]
evens'' = everyOther nats
odds''  = everyOther (tail nats)

ones = [1,1..]

data Stream a = Stream { hd :: a , tl :: Stream a}

oneS :: Stream Integer
oneS = Stream { hd = 1, tl = oneS}

data StrictList a = Nil | Cons !a !(StrictList a)
  deriving (Show,Eq)

toList :: [a] -> StrictList a
toList [] = Nil
toList (x:xs) = Cons x (toList xs)

nullList :: StrictList a -> Bool
nullList Nil = True
nullList _ = False
