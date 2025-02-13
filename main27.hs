
--	zadanie 27 Liczby Lychrel’a	--
myReverse :: [a] -> [a] 
myReverse [] = [] 
myReverse (x_char:x_string) = myReverse x_string ++ [x_char] --	pobiera pierwszy znak i dodaje na koniec tablicy --


isPalindrome :: Integer -> Bool
isPalindrome number = 
    let string_number = show number
        reverse_string_number = myReverse string_number
    in string_number == reverse_string_number


reverseNumber :: Integer -> Integer
reverseNumber number = 
    let string_number = show number
        reverse_string_number = myReverse string_number
    in read reverse_string_number :: Integer


lychrelTransform :: Integer -> Integer -> Either String Integer -- para liczb --
lychrelTransform number_of_transformations number = 
    if number_of_transformations == 0 then 
        Left "Nie udało się znaleźć kontrprzykładu."
    else 
        let sum = number + reverseNumber number
        in if isPalindrome sum then 
            Right sum 
        else 
            lychrelTransform (number_of_transformations - 1) sum


lychrelNumber :: Integer -> Integer -> Either String Integer
lychrelNumber number_of_transformations number = lychrelTransform number_of_transformations number

--	zadanie 27 Liczby Lychrel’a	--

main :: IO ()
main = do
--	zadanie 27 Liczby Lychrel’a	--
    let number_of_transformations = 10         
    let number1 = 59     
    let number2 = 196    
    let wynik1 = lychrelNumber number_of_transformations number1
    let wynik2 = lychrelNumber number_of_transformations number2
    case wynik1 of
        Right palindrome -> putStrLn ("Palindrom znaleziony: " ++ show palindrome)
        Left message -> putStrLn message
    case wynik2 of
        Right palindrome -> putStrLn ("Palindrom znaleziony: " ++ show palindrome)
        Left message -> putStrLn message
--	zadanie 27 Liczby Lychrel’a	--
