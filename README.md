# tagged

Use this package when two values share a representation but must not be mixed up, such as a customer identifier and an order identifier that are both strings: wrap the value in Tagged<Tag, Underlying>, where Tag is a phantom type that names the domain.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/tagged", branch: "main")`
- `.product(name: "Tagged", package: "tagged")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Tagged` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Tagged

- `Tagged` (struct)
- `Tagged.AtomicRepresentation` (typealias)
- `Tagged.Domain` (typealias)
- `Tagged.Duration` (typealias)
- `Tagged.Element` (typealias)
- `Tagged.Index` (typealias)
- `Tagged.Underlying` (typealias)

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
