# ball

Use this package when you need a region of all points within a radius of a center, measured by a distance function you choose.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ball", branch: "main")`
- `.product(name: "Ball", package: "ball")`
- `.product(name: "Ball Test Support", package: "ball")`

## Products

- `Ball` (library)
- `Ball Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ball

- `Ball` (struct)
- `Ball.Region` (enum)

### Ball_Test_Support

- `Ball.Laws` (enum)

## Laws

- `Ball.Laws.composition(_:_:then:)`
- `Ball.Laws.identity(_:)`
