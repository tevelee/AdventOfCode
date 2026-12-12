# Development notes

Browse the puzzles by [event year](Events). Each day keeps its statements, solution, tests, and live input together. For example, [2024 Day 16](Events/2024/Day16) contains these files.

    2024_Day16.swift
    2024_Day16Tests.swift
    2024_Day16.txt
    2024_Day16_Part1.md
    2024_Day16_Part2.md

Each annual source target (for example, `AoC-2024`) compiles its solutions. In Xcode, choose **AdventOfCode-Package → My Mac** and press **⌘U** to run every year, Utils, and FetchEvents in one test bundle. Puzzle suites are grouped by year in the Test navigator. The shared input loader finds each day’s uniquely named fixture in that bundle.

Use the suite name to run one day's examples and live test.

```sh
swift test -c release --filter 'AdventOfCodeTests.Year2024/Day16/'
```

Puzzle solvers are quiet by default. To see a solver's diagnostic output, set `AOC_TRACE=1` for the test process. For example, this shows the cube walk for 2022 Day 22.

```sh
AOC_TRACE=1 swift test -c release --filter 'AdventOfCodeTests.Year2022/Day22/part2_intro'
```

For a concise Swift Testing summary with assertion failures, run `swift test -q -c release --disable-xctest`. All current suites use Swift Testing.

Run the benchmark suite in Xcode by selecting **Benchmarks → My Mac** and pressing **⌘R**, or run `swift package benchmark` in Terminal. The [benchmark guide](Benchmarks/README.md) shows how to filter by day and compare baselines.

## Format and lint

[SwiftFormat](https://github.com/nicklockwood/SwiftFormat) owns the layout and [SwiftLint](https://github.com/realm/SwiftLint) checks the rest. Install both with `brew install swiftformat swiftlint`, then run these from the package root.

```sh
make format  # fix the code in place
make lint    # report problems without changing anything
```

The rules live in [.swiftformat](.swiftformat) and [.swiftlint.yml](.swiftlint.yml).

## Fetch puzzles

Run this from the package root to fetch the available statements and missing live inputs for a year.

```sh
swift run FetchEvents . --start 2026 --end 2026 --download-inputs --session "$AOC_SESSION"
```

Set `AOC_SESSION` to your Advent of Code session cookie. The fetcher refreshes the available statements, preserves existing Swift files and nonempty inputs, and creates a disabled test suite for each new puzzle. On the final day it scaffolds a single scored part and saves the closing statement when available.

The fetcher records each year’s solutions, tests, statements, and inputs in `Package.swift`. An input can be bundled before its solution exists. After adding or renaming files by hand, run `swift run FetchEvents . --refresh-manifest` and commit the updated inventory with the files.
