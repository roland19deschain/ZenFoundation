# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

ZenFoundation is a small, dependency-free library of Foundation and Swift standard library extensions,
distributed as a static Swift Package (`ZenFoundation`) via Swift Package Manager only.
Swift tools 6.4, Swift 6 language mode, iOS / tvOS / macOS / watchOS 26+.

[`AGENTS.md`](AGENTS.md) is the authoritative guide: project layout, build and test commands, code style,
compatibility rules and documentation format. Read it before making changes.

Key points:

- Build with `swift build`, test with `swift test`, and build for iOS, tvOS and watchOS with `xcodebuild`;
  the build must stay free of warnings.
- Treat every `public` declaration as shipped API; never duplicate a Foundation API in an extension.
- Indent with tabs and keep the Xcode indentation of blank lines.
- Do not commit, tag or push unless explicitly asked.
