# ZenFoundation

[![Swift 6.4](https://img.shields.io/badge/Swift-6.4-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/platforms-iOS%20%7C%20tvOS%20%7C%20macOS%20%7C%20watchOS-lightgrey.svg)](https://swift.org)
[![Swift Package Manager](https://img.shields.io/badge/SPM-compatible-brightgreen.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

ZenFoundation is a small, dependency-free collection of concise extensions of Foundation and the Swift
standard library: predicate builders and operators, file and URL helpers, scanners, decimals, formatters
and more. It contains no UI framework code, so it works on every Apple platform.

## Requirements

- **iOS** 26.0+ / **tvOS** 26.0+ / **watchOS** 26.0+ / **macOS** 26.0+
- Xcode with Swift 6.4+

## Installation

ZenFoundation is distributed via [Swift Package Manager](https://swift.org/package-manager/):

```swift
dependencies: [
	.package(url: "https://github.com/roland19deschain/ZenFoundation.git", from: "3.0.0")
]
```

## Usage

### Predicates

```swift
let adults: NSPredicate = .keyPath("age", within: 18...65)
let named: NSPredicate = .values(["John", "Anna"], contains: "name")
let predicate = adults && named || !NSPredicate.relationshipNotEmpty("cards")

let hasJohn: NSPredicate = .hasAtLeastOne(
	entityField: "name",
	equalTo: "John",
	inRelationship: "citizens"
)
```

### URLs and files

```swift
let url: URL = "https://example.com/search" // a URL from a string literal
url.with(["q": "swift"]) // https://example.com/search?q=swift

let file = URL.documentDirectory.appendingPathComponent("video.mov")
try file.fileSize // 10_485_760
try file.fileSizeString // "10.5 MB"
try file.modificationDate
try URL.cachesDirectory.directoryOccupiedDiskSize(includingSubfolders: true) as String // "120 MB"

try FileManager.default.createDirectoryIfNeeeded(URL.documentDirectory.appendingPathComponent("Exports"))
```

### Values and text

```swift
Decimal(string: "2.345")?.rounded(2) // 2.35
Scanner(string: "3.5 kg").scanDouble // 3.5
DateFormatter(template: "MMMMd").string(from: Date()) // "December 18"
Locale(identifier: "en").alphabet // ["A", "B", ..., "a", "b", ...]

var text = NSAttributedString(string: "Hello")
text += ", world"

UserDefaults.standard["launchCount"] = 5
let launchCount: Int? = UserDefaults.standard["launchCount"]

throw "The file is corrupted" // String is an Error
```

Every public declaration is documented: use Quick Help in Xcode (⌥-click) for details and examples.

## License

ZenFoundation is released under an MIT license. See [LICENSE](LICENSE) for more information.
