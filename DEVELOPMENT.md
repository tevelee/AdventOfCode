# Development notes

Browse the puzzles by [event year](Events). Each day keeps its statements, solution, tests, and live input together. For example, [2024 Day 16](Events/2024/Day16) contains these files.

    2024_Day16.swift
    2024_Day16Tests.swift
    2024_Day16.txt
    2024_Day16_Part1.md
    2024_Day16_Part2.md

The annual source target (`AoC-2024` in this example) compiles the solutions. Its test target (`AoC-2024-Tests`) compiles the day tests and bundles the live inputs. Swift Testing suites share the `.live` test tag and input loader in [PuzzleTestSupport](Tests/PuzzleTestSupport). A live test calls `try CurrentPuzzle(.live(in: .module))` to load the matching input from its own year's bundle.

Use the suite name to run one day's examples and live test.

```sh
swift test -c release --filter 'AoC_2024_Tests.Day16/'
```

Run `swift test -c release` to exercise the annual XCTest and Swift Testing suites.

## Fetch puzzles

Run this from the package root to fetch the available statements and missing live inputs for a year.

```sh
swift run FetchEvents . --start 2026 --end 2026 --download-inputs --session "$AOC_SESSION"
```

Set `AOC_SESSION` to your Advent of Code session cookie. The fetcher refreshes the available statements, preserves existing Swift files and nonempty inputs, and creates a disabled test suite for each new puzzle. On the final day it scaffolds a single scored part and saves the closing statement when available.

The fetcher records each year’s solutions, tests, statements, and inputs in `Package.swift`. An input can be bundled before its solution exists. After adding or renaming files by hand, run `swift run FetchEvents . --refresh-manifest` and commit the updated inventory with the files.
