# Advent of Code in Swift

Browse the puzzles by [event year](Events). Each day keeps its statements, solution, tests, and live input together. For example, [2024 Day 16](Events/2024/Day16) contains these files.

    Part1.md
    Part2.md
    Day16.swift
    Day16Tests.swift
    2024_day16.txt

Each year has a SwiftPM library and a test target. Its `TestSupport` folder contains the shared live-input loader and test tag. Use the suite name to run one day's examples and live test.

```sh
swift test -c release --filter 'AoC_2024_Tests.Day16/'
```

## Fetch puzzles

Run this from the package root to fetch the available statements and missing live inputs for a year.

```sh
swift run FetchEvents . --start 2026 --end 2026 --download-inputs --session "$AOC_SESSION"
```

Set `AOC_SESSION` to your Advent of Code session cookie. The fetcher refreshes the available statements, preserves existing Swift files and nonempty inputs, and creates a disabled test suite for each new puzzle. On the final day it scaffolds a single scored part and saves the closing statement when available.

When the fetcher adds a day to a year declared in [Package.swift](Package.swift), it advances that year's `through` value so the next build includes the new files.
