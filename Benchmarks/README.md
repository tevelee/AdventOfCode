# Puzzle runtimes

The full release suite takes **2.05 s** with Swift Testing’s default parallel execution and **9.09 s** serially. These are medians of three warm runs on an Apple M4 Pro with 24 GB of memory, macOS 27.0.1 and Apple Swift 6.3.3, measured December 5, 2026.

All **239 scored parts across 122 implemented days** returned their expected live answers. Across the 2015–2026 targets, 509 tests passed and 866 tests belong to 144 disabled suites awaiting implementations. The implemented live tests for 2023 Day 21 and 2024 Day 20 are enabled.

[Live times by puzzle and part](solutions.csv) · [Individual test times from the first serial run](tests.csv) · [Original benchmark](https://github.com/tevelee/AdventOfCode/blob/3467b6a2e82cbd4edc47e099451c38498f66a9e2/Benchmarks/README.md)

## Full-suite runs

| Release mode | Run 1 | Run 2 | Run 3 | Median including SwiftPM startup |
| --- | ---: | ---: | ---: | ---: |
| Default parallelism | 1.941 s | 2.049 s | 2.083 s | 2.541 s |
| Serial | 9.119 s | 9.088 s | 9.035 s | 9.551 s |

One additional run using SwiftPM’s unoptimized Debug configuration and default parallelism took 81.628 s (82.440 s including startup). Both configurations passed the same tests.

The earlier serial measurement took 131.324 s with 11 potentially unbounded tests isolated. Ten of those tests exceeded their individual 20 s budgets. That baseline also had three failed assertions. Each run above used the entire suite without a filter or timeout.

## Live inputs

| Event | Implemented days | Initialization and both parts, summed | Days under 100 ms |
| --- | ---: | ---: | ---: |
| 2020 | 6 | 0.182 s | 5 |
| 2021 | 25 | 1.692 s | 22 |
| 2022 | 25 | 2.055 s | 18 |
| 2023 | 25 | 1.821 s | 21 |
| 2024 | 25 | 2.194 s | 18 |
| 2025 | 12 | 0.905 s | 8 |
| 2026 | 4 | 0.034 s | 4 |

In separate live probes, 218 of 239 parts finished in under 100 ms. The longest were Chiton part 2 (959 ms), Race Condition part 1 (663 ms), and Bridge Repair part 2 (390 ms). Race Condition builds both distance maps during part 1 and reuses them in part 2. All 122 live probes produced zero lines on standard output with tracing disabled.

## Selected improvements

| Puzzle | Part | Before | After | Change |
| --- | ---: | ---: | ---: | --- |
| [Chiton](../Events/2021/Day15/Day15.swift) | 2 | 41.94 s | 959 ms | Dijkstra on a tiled `GridGraph` computes the risk of entering each cell. |
| [Beacon Scanner](../Events/2021/Day19/Day19.swift) | 1 | 17.86 s | 32 ms | Shared beacon distances identify candidate scanners. Twelve matching translations establish the alignment. |
| [Proboscidea Volcanium](../Events/2022/Day16/Day16.swift) | 2 | >180 s | 22 ms | BFS gives tunnel travel times. The elephant and human then choose disjoint valve-opening plans. |
| [Haunted Wasteland](../Events/2023/Day08/Day08.swift) | 2 | >60 s | 10 ms | Track the node and instruction offset, then synchronize the ghosts’ recurring arrivals. |
| [Step Counter](../Events/2023/Day21/Day21.swift) | 2 | 3.71 s | 18 ms | Count reachable plots by distance and parity, then extrapolate after observing stable second differences. |
| [Sand Slabs](../Events/2023/Day22/Day22.swift) | 2 | 7.89 s | 9 ms | Settle the bricks once. Edges in the support graph identify which bricks fall after each removal. |
| [A Long Walk](../Events/2023/Day23/Day23.swift) | 2 | 6.19 s | 173 ms | Compress corridors in a filtered grid graph and search the remaining junctions. Part 1 now respects slope exits. |
| [Snowverload](../Events/2023/Day25/Day25.swift) | 1 | >60 s | 27 ms | The graph library’s maximum flow finds the three-wire partition. |
| [Race Condition](../Events/2024/Day20/Day20.swift) | 2 | >180 s | 24 ms | Count cheat endpoints within reach using their Manhattan distance and time remaining to the finish. |
| [Crossed Wires](../Events/2024/Day24/Day24.swift) | 2 | 4.87 s | 0.6 ms | Trace the ripple-carry adder and verify its wiring deterministically. |

The old live answer for 2023 Day 23 part 1 was 1,698. Following the slope direction on departure gives the expected 2,430. For 2023 Day 24 part 2, exact collision arithmetic gives the expected 557,789,988,450,159. The published quine example for 2024 Day 17 now finishes by extending all possible matching octal prefixes.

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
