# ietf-bcp-47

An independent implementation of IETF BCP 47. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you want to refer to language tags such as zh-Hans-CN by their best known name, BCP 47.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main")`
- `.product(name: "IETF BCP 47", package: "ietf-bcp-47")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF BCP 47` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_BCP_47

- `BCP47` (typealias)
- `IETF.BCP.47` (enum)
- `IETF.BCP.47.Error` (typealias)
- `IETF.BCP.47.Tag` (typealias)
