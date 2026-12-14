-- les machines de Turing, à la façon INF412

data Move = GoL | Mid | GoR

-- deterministic turing machine with type of states q and alphabet n
data TM q n = TM { initial :: q,                 -- initial state
                   accepting :: q,               -- accepting state
                   rejecting :: q,               -- rejecting state
                   blank :: n,                   -- distinguished blank character
                   delta :: (q,n) -> (q,n,Move)  -- transition function
                 }

-- a configuration is a triple (u,q,v) where q is the current state,
-- v is the contents of the tape to the right of the head, and
-- u is the contents of the tape to the left of the head, in reverse order.
newtype Config q n = C ([n], q, [n])

-- extract the underlying state of a configuration
state :: Config q n -> q
state (C (_,q,_)) = q

-- extract the left/right tape of a configuration
tape :: Config q n -> ([n],[n])
tape (C (l,_,r)) = (l,r)

-- determine whether a configuration is final (accepting/rejecting)
isFinal :: Eq q => TM q n -> Config q n -> Bool
isFinal m c = state c == accepting m || state c == rejecting m

instance (Show q,Show n) => Show (Config q n) where
  show (C (u,q,v)) = concatMap show (reverse u) ++ "{" ++ show q ++ "}" ++ concatMap show v

-- compute the successor of a configuration
step :: TM q n -> Config q n -> Config q n
step m (C (u,q,[])) = step m (C (u,q,[blank m]))
step m (C (u,q,a:v')) =
  let (q',a',dir) = delta m (q,a) in
  case dir of
    Mid -> C (u,q',a':v')
    GoL -> case u of
             b:u' -> C (u',q',b:a':v')
             []   -> C ([],q',blank m:a':v')
    GoR -> C (a':u, q', v')

-- return evolution of a configuration over time
evolve :: TM q n -> Config q n -> [Config q n]
evolve m conf = iterate (step m) conf

-- setup a TM with a word in the initial state
setup :: TM q n -> [n] -> Config q n
setup m w = C ([], initial m, w)

-- run a TM while the configurations satisfy some property, and return the trace of configurations as well as the final configuration
run :: (Config q n -> Bool) -> TM q n -> [n] -> ([Config q n],Config q n)
run p m w = (cs,cf)
  where
    (cs,cf:cs') = span p (evolve m (setup m w))

-- run a TM to a halting configuration and count the number of steps
runToHalt :: Eq q => TM q n -> [n] -> Int
runToHalt m w = length $ takeWhile (not . isFinal m) (evolve m (setup m w))

-- run a TM on an initial input until it produces a boolean decision
decide :: Eq q => TM q n -> [n] -> Bool
decide m w = qf == accepting m
  where
    cf = snd $ run (not . isFinal m) m w
    qf = state cf

-- apply a TM to some initial input and return its final output, split into the pieces to the left/right of the head and truncated at blank characters
apply ::(Eq q,Eq n) => TM q n -> [n] -> ([n],[n])
apply m w = (takeWhile (/= blank m) l, takeWhile (/= blank m) r)
  where
    cf = snd $ run (not . isFinal m) m w
    (l,r) = tape cf

-- show the space-time evolution of a TM
spacetime :: (Eq q,Show q,Show n) => TM q n -> [n] -> IO ()
spacetime m w = do
  mapM_ print cs
  putStrLn "Final configuration:"
  print cf
  where
    (cs,cf) = run (not . isFinal m) m w

-- the 5-state busy beaver
data Q5 = QA | QB | QC | QD | QE | QHalt
  deriving (Show,Eq)

bb5 :: TM Q5 Int
bb5 = TM { initial = QA,
           accepting = QHalt,
           rejecting = QHalt,
           blank = 0,
           delta = del }
  where
    del (QA,0) = (QB,1,GoR)
    del (QA,1) = (QC,1,GoL)
    del (QB,0) = (QC,1,GoR)
    del (QB,1) = (QB,1,GoR)
    del (QC,0) = (QD,1,GoR)
    del (QC,1) = (QE,0,GoL)
    del (QD,0) = (QA,1,GoL)
    del (QD,1) = (QD,1,GoL)
    del (QE,0) = (QHalt,0,GoR)
    del (QE,1) = (QA,0,GoL)

main :: IO ()
main = print (runToHalt bb5 (repeat 0))
