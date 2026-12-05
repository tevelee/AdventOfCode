# Advent of Code in Swift

Browse the puzzles by [event year](Events). Each day keeps its statements, solution, tests, and live input together. For example, [2024 Day 16](Events/2024/Day16) contains these files.

    2024_Day16.swift
    2024_Day16Tests.swift
    2024_Day16.txt
    2024_Day16_Part1.md
    2024_Day16_Part2.md

The annual source target (`AoC-2024` in this example) compiles the solutions. Its test target (`AoC-2024-Tests`) compiles the day tests and bundles the live inputs. All years share the `.live` test tag and input loader in [PuzzleTestSupport](Tests/PuzzleTestSupport). A live test calls `try CurrentPuzzle(.live(in: .module))` to load the matching input from its own year's bundle.

Use the suite name to run one day's examples and live test.

```sh
swift test -c release --filter 'AoC_2024_Tests.Day16/'
```

Puzzle solvers are quiet by default. To see a solver's diagnostic output, set `AOC_TRACE=1` for the test process. For example, this shows the cube walk for 2022 Day 22.

```sh
AOC_TRACE=1 swift test -c release --filter 'AoC_2022_Tests.Day22/part2_intro'
```

For a concise Swift Testing summary with assertion failures, run `swift test -q -c release --disable-xctest`. All current suites use Swift Testing.

Run the benchmark suite in Xcode by selecting **Benchmarks → My Mac** and pressing **⌘R**, or run `swift package benchmark` in Terminal. The [benchmark guide](Benchmarks/README.md) shows how to filter by day and compare baselines.

## Fetch puzzles

Run this from the package root to fetch the available statements and missing live inputs for a year.

```sh
swift run FetchEvents . --start 2026 --end 2026 --download-inputs --session "$AOC_SESSION"
```

Set `AOC_SESSION` to your Advent of Code session cookie. The fetcher refreshes the available statements, preserves existing Swift files and nonempty inputs, and creates a disabled test suite for each new puzzle. On the final day it scaffolds a single scored part and saves the closing statement when available.

SwiftPM discovers each year’s solutions, tests, statements, and inputs in its `Events/YYYY/DayNN` folders. An input can be bundled before its solution exists. When fetching adds files, the fetcher refreshes the manifest cache for the next build. If you add or rename files by hand, use `swift test --manifest-cache none` to rediscover them.
