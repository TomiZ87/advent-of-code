import Data.List (group, sort, sortBy)
import Data.Ord (comparing)

reverseInts :: [Int] -> [Int]
reverseInts [] = []
reverseInts (x:xs) = reverseInts xs ++ [x]

byFreqAsc :: Ord Int => [Int] -> [Int]
byFreqAsc = map head . sortBy (comparing length) . group . sort

main :: IO ()
main = do
  nums <- map read . filter (not . null) . lines <$> readFile "src/2026/day01/input.txt" :: IO [Int]
  putStrLn $ "Part 1: " ++ show (product (take 3 (reverseInts (byFreqAsc nums))))
  putStrLn $ "Part 2: " ++ show (product (take 3 (byFreqAsc nums)))
