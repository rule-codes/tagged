# tagged

Use this package when two values share a representation but must not be mixed up, such as a customer identifier and an order identifier that are both strings: wrap the value in Tagged<Tag, Underlying>, where Tag is a phantom type that names the domain.

Class: atom.

## Products

- `Tagged` (library)
- `Tagged Test Support` (library)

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

### Tagged_Test_Support

- `Array.Underlying` (typealias)
- `ContiguousArray.Underlying` (typealias)
- `Dictionary.Underlying` (typealias)
- `Set.Underlying` (typealias)
