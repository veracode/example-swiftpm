# example-swiftpm

Fixture project for the Veracode SCA agent (srcclr) SwiftPM regression tests.

* `Package.swift` declares `swift-log` and `swift-nio` (exact versions).
* `Package.resolved` is committed; `swift-nio` pulls in its own transitive
  dependencies, which only the native scan (`swift package show-dependencies`)
  reports with parent/child edges. `srcclr scan --quick` reads the flat pin list.

Do not change this repository without re-capturing the agent's regression
goldens (`regression/suites/swiftpm.yml` in srcclr-agent).
