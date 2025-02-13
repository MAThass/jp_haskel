-- the final cost is the sum of costs of all elements
cost :: Int -> Int
cost n
  | n == 0 = 0
  | n == 1 = 1
  | n == 2 = 5
  | otherwise =
      let wordCost = generateCosts n
       in sum wordCost

-- costs are generated iteratively
generateCosts :: Int -> [Int]
generateCosts n = foldl updateCosts [1, 4] [2 .. (n - 1)]

-- adds 1 to the cheapest element, and new element is the cheapest + 4
-- can be thought of as splitting the cheapest element into two, by appending a bit to the end
-- it's best to split the cheapest element,
-- because the total cost of new elements is 2*previous + 5, and the previous is removed
-- for example 00 (2) becomes 000 (3), and 001 (6)
updateCosts :: [Int] -> Int -> [Int]
updateCosts costs n =
  let (minCost, minIndex) = minimum [(costs !! j, j) | j <- [0 .. (n - 1)]]
      updatedCosts = take minIndex costs ++ [(minCost + 1)] ++ drop (minIndex + 1) costs
   in updatedCosts ++ [(minCost + 4)]

main :: IO ()
main = mapM_ (\i -> putStrLn $ show i ++ " : " ++ show (cost i)) [0 .. 99]
