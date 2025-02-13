module Main where

-- making char from int - subfunction for isValid
intToDigit' :: Int -> Char
intToDigit' n 
    | n >= 0 && n <= 9 = toEnum (n + fromEnum '0')
    | otherwise = error "Given char is not a digit"

-- checking num of a certain digit in the number
countDigits :: String -> Char -> Int
countDigits str digit = length (filter (== digit) str)

-- checking if num of every digit is not greater than p
isValid :: Int -> Int -> Int -> Bool
isValid m p num = 
    let numStr = show num
        validDigits = all (\digit -> digit >= '0' && digit <= intToDigit' m) numStr -- checking if a digit is between 0 and m
        digitCounts = all (\digit -> countDigits numStr digit <= p) numStr  -- checking if there is no more than p certain digits in the number
    in validDigits && digitCounts

-- generating an infinite list of valid numbers - lazy evaluation
generateNumbers :: Int -> Int -> [Int]
generateNumbers m p = filter (\num -> isValid m p num) [0..]

-- subfunction for generateGreatestNumber
generateOnes :: Int -> Int
generateOnes 0 = 0
generateOnes p = 10^(p-1) + generateOnes (p-1)

-- generating x num - greatest number in generated numbers
generateGreatestNumber :: Int -> Int -> Int
generateGreatestNumber 0 p = 0
generateGreatestNumber m p = 
    let ones = generateOnes p
    in m*ones*10^(m*p) + generateGreatestNumber (m-1) p

-- finding index of the x
findIndex :: Int -> [Int] -> Int
findIndex _ [] = -1 -- element not found
findIndex x (y:ys)
    | x == y    = 0 
    | otherwise = let idx = findIndex x ys
                  in if idx == -1 then -1 else idx + 1

-- finding index of the greatest number
findIndexOfGreatestNumber :: Int -> Int -> Int -> Int
findIndexOfGreatestNumber m p num = findIndex num (generateNumbers m p)

-- returning n-th number
giveResult n m p
    | (n - 1) > maxIndex = -1 
    | otherwise = generateNumbers m p !! (n - 1) -- n-th num, n-th - 1 index
  where
    num = generateGreatestNumber m p
    maxIndex = findIndexOfGreatestNumber m p num 
        

main :: IO ()
main = do
    putStrLn "Enter three numbers: n - the number in the sequence, m - the largest digit that can appear in the sequence, p - how many times each digit can appear"
    
    nStr <- getLine
    let n = read nStr :: Int
    
    mStr <- getLine
    let m = read mStr :: Int
    
    pStr <- getLine
    let p = read pStr :: Int
    
    let result = giveResult n m p
    let greatestNumber = generateGreatestNumber m p

    if result < 0 then putStrLn $ "Sequence is shorter than n" else putStrLn $ "N-th number in the sequence: " ++ show result
