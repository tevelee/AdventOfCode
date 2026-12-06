# Puzzle benchmarks

## Run in Xcode

Open `Package.swift`, select the **Benchmarks** scheme and **My Mac**, then press **⌘R**. The full suite prints its percentile tables in the debug console (**⇧⌘Y**).

To run one day, open **Product → Scheme → Edit Scheme → Run → Arguments**. Under **Environment Variables**, enable `AOC_BENCHMARK_FILTER` and enter a pattern such as `2021 Day 6 .*` as the value, without quotes. Uncheck it to run the full suite again.

## Run in Terminal

From the package root, run the entire suite or filter by puzzle.

```sh
swift package benchmark
swift package benchmark run --filter '2021 Day 6 .*'
```

Use `swift package benchmark list` to see the cases. To run with the same compiler and macOS SDK as the Xcode scheme, use `xcrun --sdk macosx --toolchain XcodeDefault swift package benchmark`. The plugin builds in Release mode and reports wall-clock percentiles. The P50 column is the median. [Ordo One’s Benchmark documentation](https://github.com/ordo-one/benchmark)

The [M4 Pro results](M4-Pro.md) include initialization and every scored part. Each row gives its time unit and sample count.

## What each case measures

Each sample uses the live input file from the puzzle’s `Events/YYYY/DayNN` folder. The year registrations pass the same sizes, bounds, and other parameters as the live tests.

| Case | Measured work |
| --- | --- |
| Init | Construct a fresh solver. This includes reading and parsing for solvers that load the file in their initializer. |
| Part 1 | Solve the first part on a freshly constructed solver. Streaming solvers read the input here. |
| Part 2 | Solve the second part after part 1 has run on the same instance. This preserves caches shared between parts. |

Each case gets two warmup iterations and up to 20 measured samples, with a ten-second sampling budget. Whole-package timings and answer checks come from Swift Testing. To reproduce a warm Release test run, build once and then skip the build.

```sh
swift test -q -c release --disable-xctest
swift test -q -c release --skip-build --disable-xctest
```

For individual example and live-test durations, run `swift test -c release --skip-build --disable-xctest --no-parallel`. Swift Testing prints the outcome and duration for each test.

## Compare a change

Capture a baseline before editing a solver. Run the comparison on the same machine with the same toolchain and filter.

```sh
swift package --allow-writing-to-package-directory benchmark baseline update before --filter '2021 Day 6 .*'
swift package benchmark baseline compare before --filter '2021 Day 6 .*'
```

The plugin stores full baselines in `.benchmarkBaselines/` locally. To display the saved measurements as a Markdown table, use `swift package benchmark baseline read before --grouping metric --format markdown`.

When you implement another puzzle, add its initializer and scored parts to the corresponding [year registration](Puzzles). The [earlier runtime report](https://github.com/tevelee/AdventOfCode/blob/3c06c552f74b71cfbae8152669afe0507119f17d/Benchmarks/README.md) records the historical suite timings and solver optimizations.
