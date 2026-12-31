import System.Random (randomRIO, randomIO)
import System.IO (hFlush, stdout)

askguess :: (Int, Int) -> IO ()
askguess (ans, count) = do
  putStr "Guess the number between 1 and 100: "
  hFlush stdout
  guess <- getLine
  let guessi = read guess :: Int
  if guessi < ans
    then do
      putStr "Too low!\n"
      askguess(ans, count + 1)
  else if guessi > ans
    then do
      putStr "Too high!\n"
      askguess(ans, count + 1)
  else
    putStr ("Correct! You took "++show count++" guesses.") 

main :: IO ()
main = do
  ans <- randomRIO (1, 100 :: Int)
  -- print ans
  askguess (ans, 1)