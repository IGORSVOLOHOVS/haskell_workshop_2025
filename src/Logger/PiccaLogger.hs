module Logger.PiccaLogger where

import Domain.Picca
import Data.Time.Clock
import Data.Time.Format (defaultTimeLocale, formatTime)
import System.IO

-- File path for log storage
logFilePath :: FilePath
logFilePath = "picca.log"

data LogLevel = Info | Warn | Error deriving (Show, Eq)

-- Pure formatting of one log line (without the trailing newline),
-- e.g. "[2026-12-03 12:00:00] [Info] Pizza is ready ..."
formatLogLine :: UTCTime -> LogLevel -> String -> String
formatLogLine now level msg =
  "[" ++ formatTime defaultTimeLocale "%Y-%m-%d %H:%M:%S" now ++ "] [" ++ show level ++ "] " ++ msg

-- Every log line goes to the console (so a run shows its result)
-- and is appended to picca.log, as before.
logMsg :: LogLevel -> String -> IO ()
logMsg level msg = do
  now <- getCurrentTime
  let logLine = formatLogLine now level msg
  putStrLn logLine
  hFlush stdout
  appendFile logFilePath (logLine ++ "\n")

logPiccaReady :: Picca -> IO ()
logPiccaReady picca =
  logMsg Info $ "Pizza is ready to be served: " ++ show picca
