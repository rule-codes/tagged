# tagged

Use this package when two values share a representation but must not be mixed up, such as a customer identifier and an order identifier that are both strings: wrap the value in Tagged<Tag, Underlying>, where Tag is a phantom type that names the domain.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/tagged", branch: "main")`
- `.product(name: "Tagged", package: "tagged")`
- `.product(name: "Tagged Test Support", package: "tagged")`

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

## Notice

This repository is a fork of [pointfreeco/swift-tagged](https://github.com/pointfreeco/swift-tagged).

That work is under the MIT License:

```
MIT License

Copyright (c) 2019 Point-Free, Inc.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
