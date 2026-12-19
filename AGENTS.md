# AGENTS.md

Guidance for AI coding agents working in this repository, including Claude Code: this is the only agent guide,
there is no separate `CLAUDE.md`.

Key rules:

- Build with `swift build`, test with `swift test`, and build for iOS, tvOS and watchOS with `xcodebuild`;
  the build must stay free of warnings.
- Treat every `public` declaration as shipped API; never duplicate a Foundation API in an extension.
- Indent with tabs and keep the Xcode indentation of blank lines.
- Do not commit, tag or push unless explicitly asked.

## Project overview

ZenFoundation is a small, dependency-free library of extensions of Foundation and the Swift standard library:
`NSPredicate` builders and operators, `URL` helpers (files, disk space, query parameters, string literals),
`Scanner`, `Decimal`, `DateFormatter`, `CharacterSet`, `Locale`, `FileManager`, `OperationQueue`,
`UserDefaults`, `NSAttributedString` and `String` conveniences.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platforms: iOS 26+, tvOS 26+, macOS 26+, watchOS 26+.
- Product: a single **static** library `ZenFoundation`.
- Imports only `Foundation`; no UI frameworks, so the code compiles on every supported platform.

## Layout

```
Package.swift
Sources/
  Foundation/<Type>/<Type>+<Capability>.swift   extensions of Foundation types
  Swift/<Type>/<Type>+<Capability>.swift        extensions of Swift standard library types
Tests/                                          XCTest target, one file per area
```

## Build & test

```bash
swift build
swift test
# every platform must compile, not only macOS:
xcodebuild -scheme ZenFoundation -destination 'generic/platform=iOS' build
xcodebuild -scheme ZenFoundation -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenFoundation -destination 'generic/platform=watchOS' build
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.
Tests must be deterministic: pass explicit locales and time zones, create file system fixtures in a unique
temporary directory and remove them, use a separate `UserDefaults` suite, do not depend on free disk capacity.

## Conventions

### Files and naming
- One capability per file, named `<Type>+<Capability>.swift`, placed in the directory of the extended type.
- Prefer extensions over wrapper types.

### Code style
- Indent with **tabs**.
- Blank lines keep the Xcode indentation: inside `{ ... }` a blank line consists of as many tabs as there are
  enclosing braces (one inside a type or an extension, two inside its method). Blank lines at the top level stay empty.
  Never strip this whitespace.
- Annotate the type of a local constant or variable when the compiler has to infer it from a non-trivial
  expression: arithmetic, `??`, ternary operators, collection literals, chains of closures.
  Do not annotate when the type is obvious: initializer calls, properties and methods with a known result type,
  casts and optional bindings of them.
- Avoid `static` stored properties and helper methods: keep logic in instance members or in a separate helper type
  whose instance does the work. Static convenience constructors (`NSPredicate.alwaysTrue`, `URL.documentDirectory`,
  the `NSPredicate` factory methods) are fine.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine.
- When a public declaration is renamed on request, remove the old name: do not keep it as a deprecated alias
  (`@available(*, deprecated, renamed:)`) unless the maintainer explicitly asks for one.
- Preserve the existing overload sets: several conveniences intentionally expose the same operation with
  different return types (`deviceRemainingFreeSpace` and `directoryOccupiedDiskSize` return `Int` or `String`).
- Compatibility-sensitive surfaces: the global `NSPredicate` operators (`&&`, `||`, `+`, `-`, `|`, `!`),
  the global `NSAttributedString` operators, `URL: ExpressibleByStringLiteral` and `String: Error, LocalizedError`.
- **Never duplicate an API of Foundation**: an extension member with the same name as a Foundation member
  (for example `URL.cachesDirectory` or `Decimal.isZero`) makes every use of it ambiguous for the clients.
- Build predicates with `NSPredicate(format:argumentArray:)`: never interpolate values into the format string
  and never pass Swift integers to `%@` through `CVarArg`.

### Concurrency (Swift 6)
- The library has no shared mutable state and no own types; keep it that way. Value types added in the future
  conform to `Sendable` and `Equatable`.

### Documentation
Every declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: units, default values, side effects, edge cases.
///
/// ```swift
/// Decimal(string: "2.345")?.rounded(2) // 2.35
/// ```
///
/// - Parameters:
///   - scale: The number of fractional digits to keep.
///   - mode: The rounding mode.
/// - Returns: The rounded value.
````

- Use `- Parameter name:` for a single parameter and `- Parameters:` with an indented list for several.
- Use `- Returns:`, `- Throws:`, `- Precondition:`, `- Warning:` (crashes, exceptions, races).
- Code examples use fenced ```` ```swift ```` blocks; the results in examples must be correct (cover them with tests).
- Refer to code with backticks (`nil`, `true`, `URL`), write "a Boolean value" for `Bool` results.
- Members that implement protocol requirements inherit their documentation.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- Releases: commits go to `develop`, `master` is fast-forwarded to `develop`, the release is a lightweight
  tag in the `MAJOR.MINOR.PATCH` format (e.g. `3.0.0`) pushed together with both branches.
- `LICENSE` intentionally has no year in the copyright line.
