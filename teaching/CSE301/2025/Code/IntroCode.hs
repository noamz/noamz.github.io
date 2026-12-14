
partition :: (a -> Bool) -> [a] -> ([a],[a])
partition p []     = ([],[])
partition p (x:xs) = if p x then (x:ts,fs) else (ts,x:fs)
  where
    (ts,fs) = partition p xs

qsort :: Ord a => [a] -> [a]
qsort []     = []
qsort (x:xs) = qsort left ++ [x] ++ qsort right
  where
    (left,right) = partition (\y -> y < x) xs
