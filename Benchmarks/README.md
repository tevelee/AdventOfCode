# Puzzle runtimes

The full package passes in **5.76 s in Debug** and **0.75 s in Release** with default parallelism. Measurements are from an Apple M4 Pro with 24 GB of memory running macOS 27.0.1 and Apple Swift 6.3.3 on December 5, 2026.

Across the 2015–2026 targets, 575 tests passed and 866 tests belong to 144 disabled suites awaiting implementations. Separate live runs verified **239 scored answers across 122 implemented days**. All 122 solvers were silent on standard output with tracing disabled.

[Timings by puzzle and part](solutions.csv) · [Timings and outcomes by test](tests.csv) · [Previous measurements](https://github.com/tevelee/AdventOfCode/blob/5e0ab2dccbd6daae001521605204cdf648882da5/Benchmarks/README.md) · [Original benchmark](https://github.com/tevelee/AdventOfCode/blob/3467b6a2e82cbd4edc47e099451c38498f66a9e2/Benchmarks/README.md)

## Full-suite runs

| Build and execution | Prior suite | Run 1 | Run 2 | Run 3 | Median | Median including SwiftPM startup |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Debug, parallel | 81.628 s | 5.816 s | 5.764 s | 5.338 s | 5.764 s | 6.205 s |
| Debug, serial | 160.864 s | 15.252 s | — | — | 15.252 s | 15.723 s |
| Release, parallel | 2.049 s | 0.768 s | 0.733 s | 0.754 s | 0.754 s | 1.196 s |
| Release, serial | 9.088 s | 3.193 s | 3.117 s | 3.146 s | 3.146 s | 3.585 s |

Times measure unfiltered, warm test runs after compilation. The first run of each mode also wrote the test event stream. Serial Debug was measured once at each revision. The prior release figures are three-run medians and the prior parallel Debug time is a single observation.

## Live inputs

| Year | Implemented days | Initialization and both parts, summed | Days under 100 ms |
| --- | ---: | ---: | ---: |
| 2020 | 6 | 0.059 s | 6 |
| 2021 | 25 | 0.323 s | 25 |
| 2022 | 25 | 0.644 s | 23 |
| 2023 | 25 | 0.915 s | 24 |
| 2024 | 25 | 0.697 s | 23 |
| 2025 | 12 | 0.329 s | 11 |
| 2026 | 4 | 0.031 s | 4 |

236 of 239 parts finished in under 100 ms. The longest were Clumsy Crucible part 2 (189 ms), Clumsy Crucible part 1 (186 ms), and Reindeer Maze part 1 (151 ms).

## Selected changes

Each timing includes initialization and both live parts from one release run.

| Puzzle | Prior | Current | What changed |
| --- | ---: | ---: | --- |
| [2021 Day 12 · Passage Pathing](../Events/2021/Day12) | 126.8 ms | 1.9 ms | Cache the route count for each cave, set of visited small caves, and remaining repeat visit. |
| [2021 Day 15 · Chiton](../Events/2021/Day15) | 1003.4 ms | 17.5 ms | Visit cave risk levels in increasing order with a queue for each possible edge weight. |
| [2022 Day 24 · Blizzard Basin](../Events/2022/Day24) | 538.0 ms | 17.5 ms | Use the valley grid for expedition moves and share the wind forecast across all three trips. |
| [2023 Day 23 · A Long Walk](../Events/2023/Day23) | 178.6 ms | 14.1 ms | Compress corridors into junctions and bound the length of the remaining hike. |
| [2024 Day 9 · Disk Fragmenter](../Events/2024/Day09) | 139.2 ms | 1.9 ms | Move whole files into eligible free spans using a cursor for each file length. |
| [2024 Day 20 · Race Condition](../Events/2024/Day20) | 688.1 ms | 28.8 ms | Compute arrival times over a filtered track grid and count reachable cheat endpoints. |
| [2025 Day 8 · Playground](../Events/2025/Day08) | 120.9 ms | 25.3 ms | Use union-find for circuit sizes and Kruskal’s algorithm for the connection that joins the last circuits. |
| [2025 Day 9 · Movie Theater](../Events/2025/Day09) | 199.1 ms | 4.7 ms | Test a proposed rectangle against prefix sums on the compressed theater floor. |
| [2025 Day 10 · Factory](../Events/2025/Day10) | 322.8 ms | 72.7 ms | Reuse button combinations for both indicator lights and joltage counters. |

The graph library also expresses page precedence with a topological sort, finds LAN parties with Bron–Kerbosch clique search, and follows legal keypad routes with breadth-first search.

Two puzzle details affect how to interpret the answers. In 2025 Day 12, the published packing example fits two regions and the live answer is 541. The solver tries rotated and reflected placements whenever simple area bounds cannot decide the result. In 2024 Day 14, the solver identifies the tree by its 31 × 33 rectangular frame, a feature of this live input.

## Repeating a measurement

Run the whole suite in release mode. SwiftPM builds any changes first. After building, `--skip-build` measures tests and runner startup alone.

```sh
swift test -q -c release --disable-xctest
```

For individual test timings, use serial execution so other tests do not compete for CPU. The CSV reader requires Python 3.10 or later.

```sh
swift test -q -c release --skip-build --disable-xctest --no-parallel \
  --event-stream-output-path /tmp/aoc-tests.jsonl
python3 Benchmarks/test_timings.py /tmp/aoc-tests.jsonl
```

The test CSV includes initialization, assertions, all 2021 Day 1 variants, and the examples. The live CSV measures one process per day using the bundled input and the parameters and expected answers in its live test. Initialization and each canonical part are timed separately with a monotonic clock. Both parts share a puzzle instance, so part 1 may populate a cache used in part 2. Individual part times are single observations and exclude compilation, process startup and assertions.

Solvers are quiet by default. This command enables the movement trace for one example.

```sh
AOC_TRACE=1 swift test -q -c release --disable-xctest --filter 'AoC_2022_Tests.Day22/part2_intro'
```
