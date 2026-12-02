myEnum :: Char -> Int
myEnum 'r' = 0
myEnum 'o' = 1
myEnum 'y' = 2
myEnum 'g' = 3
myEnum 'b' = 4
myEnum 'v' = 5

stepDelta :: Char -> Char -> Int
stepDelta previous current = (mod (myEnum current - myEnum previous - 1) 6) + 1

solve :: String -> [Int]
solve input = zipWith stepDelta ('r' : input) input

main :: IO ()
main = do
    charas <- readFile "src/2026/day02/input.txt"
    putStrLn $ "Part 1: " ++ show (sum (solve charas))
    putStrLn $ "Part 2: " ++ show (length (solve charas) * 6 - 5)
