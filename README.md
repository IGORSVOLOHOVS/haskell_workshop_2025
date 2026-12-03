# Picca Project

A professional Haskell project for pizza (picca) creation using Clean Architecture, Facade, Builder, and file-based logging.

## Try it without keys / hardware

Nothing to configure: the program needs no keys, accounts or devices. It builds
a sample pizza (synthetic data) and prints the log line to the console (it is
also appended to `picca.log`).

```
cabal run picca
```

Expected output (the timestamp is the current time):

```
[2026-12-03 12:00:00] [Info] Pizza is ready to be served: Picca {size = Large, crust = Thin, toppings = [Cheese,Pepperoni]}
```

Any GHC 9.x works (CI builds with 9.4.7, 9.8 and 9.12). No GHC at all? Download
`picca.exe` from the `picca-windows-x64` artifact of the latest
[Haskell CI run](https://github.com/IGORSVOLOHOVS/haskell_workshop_2025/actions/workflows/ci.yml)
(artifacts need a GitHub login; releases for `v*` tags do not) and run `.\picca.exe` - same output.

## Build

```
cabal build
```

## Run

```
cabal run picca
```

## Test

```
cabal test
```

## Lint & Format

```
hlint src app test
ormolu -i $(find src app test -name '*.hs')
```

## Docker

Build and run in Docker:

```
docker build -t picca .
docker run --rm picca
```

## Logging

Logs are printed to the console and appended to `picca.log` in the project root (git-ignored). Log level and path can be configured in future releases.
# HaskellTest