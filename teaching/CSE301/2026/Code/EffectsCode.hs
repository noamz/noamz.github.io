
import Control.Monad.State

data Expr = Con Double | Sub Expr Expr | Div Expr Expr

eval :: Expr -> Double
eval (Con c)     = c
eval (Sub e1 e2) = eval e1 - eval e2
eval (Div e1 e2) = eval e1 / eval e2

e1 = Sub (Div (Con 2) (Con 4)) (Con 3)
e2 = Sub (Con 1) (Div (Con 2) (Con 2))
e3 = Div (Con 1) (Sub (Con 2) (Con 2))
e4 = Sub (Sub e3 (Con 1)) e3

eval1 :: Expr -> Maybe Double
eval1 (Con c)     = Just c
eval1 (Sub e1 e2) =
  case (eval1 e1, eval1 e2) of
    (Just x1, Just x2) -> Just (x1 - x2)
    _                  -> Nothing
eval1 (Div e1 e2) =
  case (eval1 e1, eval1 e2) of
    (Just x1, Just x2)
      | x2 /= 0   -> Just (x1 / x2)
      | otherwise -> Nothing
    _             -> Nothing

eval2 :: Expr -> Int -> (Double,Int)
eval2 (Con c)     n =
  (if mod n 3 == 2 then 0 else c,n+1)
eval2 (Sub e1 e2) n =
  let (x1, o) = eval2 e1 n in
  let (x2, p) = eval2 e2 o in
  (x1-x2, p)
eval2 (Div e1 e2) n =
  let (x1, o) = eval2 e1 n in
  let (x2, p) = eval2 e2 o in
  (x1/x2, p)

eval2Top :: Expr -> Double
eval2Top e = fst (eval2 e 0)

eval3 :: Expr -> Int -> Maybe (Double,Int)
eval3 (Con c)     n =
  Just (if mod n 3 == 2 then 0 else c,n+1)
eval3 (Sub e1 e2) n =
  case eval3 e1 n of
    Nothing -> Nothing
    Just (x1, o) -> case eval3 e2 o of
      Nothing -> Nothing
      Just (x2, p) -> Just (x1-x2, p)
eval3 (Div e1 e2) n =
  case eval3 e1 n of
    Nothing -> Nothing
    Just (x1, o) -> case eval3 e2 o of
      Nothing -> Nothing
      Just (x2, p)
        | x2 /= 0 -> Just (x1/x2, p)
        | otherwise -> Nothing

eval3Top :: Expr -> Maybe Double
eval3Top e = case eval3 e 0 of
               Nothing -> Nothing
               Just (x,_) -> Just x

eval3' :: Expr -> StateT Int Maybe Double
eval3' (Con c)     = get >>= \n ->
                     put (n+1) >> return (if mod n 3 == 2 then 0 else c)
eval3' (Sub e1 e2) = do
  x1 <- eval3' e1
  x2 <- eval3' e2
  return (x1-x2)
eval3' (Div e1 e2) = do
  x1 <- eval3' e1
  x2 <- eval3' e2
  if x2 /= 0 then return (x1/x2) else lift Nothing
eval3'Top e = runStateT (eval3' e) 0 >>= return . fst

eval1' :: Expr -> Maybe Double
eval1' (Con c)     = return c
eval1' (Sub e1 e2) =
  eval1' e1 >>= \x1 ->
  eval1' e2 >>= \x2 ->
  return (x1 - x2)
eval1' (Div e1 e2) =
  eval1' e1 >>= \x1 ->
  eval1' e2 >>= \x2 ->
  if x2 /= 0 then return (x1 / x2) else Nothing

eval2' :: Expr -> State Int Double
eval2' (Con c)    =
  get >>= \n ->
  put (n+1) >>= \_ ->
  return (if mod n 3 == 2 then 0 else c)
eval2' (Sub e1 e2) =
  eval2' e1 >>= \x1 ->
  eval2' e2 >>= \x2 ->
  return (x1-x2)
eval2' (Div e1 e2) =
  eval2' e1 >>= \x1 ->
  eval2' e2 >>= \x2 ->
  return (x1/x2)
eval2Top' e = fst (runState (eval2' e) 0)
