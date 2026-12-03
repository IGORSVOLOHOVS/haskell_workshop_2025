module Main where


import Builder.PiccaBuilder
import Data.Time.Calendar (fromGregorian)
import Data.Time.Clock (UTCTime (..), secondsToDiffTime)
import Domain.Picca
import Facade.PiccaFacade
import Logger.PiccaLogger
import System.Exit (exitFailure)
import Test.HUnit

builderTest :: Test
builderTest = TestCase $ do
  let builder = setSize Medium . setCrust Thick . addTopping Cheese . addTopping Ham $ emptyBuilder
      picca = buildPicca builder
  assertEqual "Builder should create correct Picca" (Just (Picca Medium Thick [Ham, Cheese])) picca

facadeTest :: Test
facadeTest = TestCase $ do
  let facade = piccaFacade
      builder = withSize facade Small $ withCrust facade Thin $ withTopping facade Olives $ startBuilder facade
      picca = finish facade builder
  assertEqual "Facade should create correct Picca" (Just (Picca Small Thin [Olives])) picca

logLineTest :: Test
logLineTest = TestCase $ do
  let noon = UTCTime (fromGregorian 2026 12 3) (secondsToDiffTime (12 * 3600))
      picca = Picca Large Thin [Cheese, Pepperoni]
  assertEqual "Log line should carry timestamp, level and message"
    "[2026-12-03 12:00:00] [Info] Pizza is ready to be served: Picca {size = Large, crust = Thin, toppings = [Cheese,Pepperoni]}"
    (formatLogLine noon Info ("Pizza is ready to be served: " ++ show picca))

main :: IO ()
main = do
  counts <- runTestTT $ TestList [builderTest, facadeTest, logLineTest]
  if errors counts + failures counts > 0 then exitFailure else return ()
