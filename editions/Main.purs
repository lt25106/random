module Main where

import Prelude
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (log)
import Effect.Random (randomInt)
import Effect.Ref as Ref
import Node.ReadLine as RL

main :: Effect Unit
main = do
  answer <- randomInt 0 100
  count <- Ref.new 0
  input <- RL.createConsoleInterface RL.noCompletion
  log "Guess 0 to 100"
  RL.setLineHandler input \line -> case fromString line of
    Just n | n >= 0 && n <= 100 -> do
      tries <- Ref.modify (_ + 1) count
      if n == answer then do
        log ("Correct! Guesses taken: " <> show tries)
        RL.close input
      else log (if n < answer then "Too low!" else "Too high!")
    _ -> pure unit
