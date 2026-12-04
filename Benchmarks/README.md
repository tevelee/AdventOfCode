# Puzzle runtimes

Release build on an Apple M4 Pro with 24 GB of memory, macOS 27.0.1 and Apple Swift 6.3.3. Measured December 5, 2026.

The baseline covers all 122 implemented days and 239 scored parts. The 144 unfinished suites, including all of 2015–2019, remain disabled. The two implemented puzzles with disabled live tests were timed directly.

[Live-input timings by day and part](solutions.csv) · [Timings and outcomes for every discovered test](tests.csv)

## Live inputs

| Event | Implemented days | Days that returned all answers | Time for those days | Days under 100 ms |
| --- | ---: | ---: | ---: | ---: |
| 2020 | 6 | 6 | 0.174 s | 5 |
| 2021 | 25 | 25 | 70.547 s | 19 |
| 2022 | 25 | 24 | 17.148 s | 16 |
| 2023 | 25 | 23 | 23.794 s | 17 |
| 2024 | 25 | 24 | 8.919 s | 15 |
| 2025 | 12 | 12 | 2.283 s | 8 |
| 2026 | 4 | 4 | 0.035 s | 4 |

Times include initialization. Returned incorrect answers count as completed measurements and are flagged in the CSV. The year totals omit days with unfinished parts.

### Slowest parts that returned the expected answer

| Puzzle | Part | Live time |
| --- | ---: | ---: |
| [2021 Day 15 · Chiton](../Events/2021/Day15) | 2 | 41.937 s |
| [2021 Day 19 · Beacon Scanner](../Events/2021/Day19) | 1 | 17.857 s |
| [2023 Day 22 · Sand Slabs](../Events/2023/Day22) | 2 | 7.895 s |
| [2023 Day 23 · A Long Walk](../Events/2023/Day23) | 2 | 6.187 s |
| [2021 Day 21 · Dirac Dice](../Events/2021/Day21) | 2 | 5.915 s |
| [2024 Day 24 · Crossed Wires](../Events/2024/Day24) | 2 | 4.868 s |
| [2022 Day 24 · Blizzard Basin](../Events/2022/Day24) | 2 | 4.358 s |
| [2022 Day 19 · Not Enough Minerals](../Events/2022/Day19) | 2 | 3.966 s |
| [2023 Day 21 · Step Counter](../Events/2023/Day21) | 2 | 3.710 s |
| [2024 Day 20 · Race Condition](../Events/2024/Day20) | 1 | 3.171 s |

Of the 232 parts that returned the expected answer, 196 finished in under 100 ms. Chiton part 2 alone takes roughly 42 s, so it sets a lower bound even for a run that executes independent tests in parallel.

### Incomplete and incorrect live runs

| Puzzle | Part | Observation |
| --- | ---: | --- |
| [2022 Day 16](../Events/2022/Day16) | 2 | Still running at 180.0 s |
| [2023 Day 8](../Events/2023/Day08) | 1 | Still running at 60.0 s |
| [2023 Day 8](../Events/2023/Day08) | 2 | Still running at 60.0 s |
| [2023 Day 23](../Events/2023/Day23) | 1 | Returned an incorrect answer in 343.043 ms |
| [2023 Day 24](../Events/2023/Day24) | 2 | Returned an incorrect answer in 6.147 ms |
| [2023 Day 25](../Events/2023/Day25) | 1 | Still running at 60.0 s |
| [2024 Day 20](../Events/2024/Day20) | 2 | Still running at 180.0 s |

Both parts of 2024 Day 20 crossed 1,450 MiB on the first attempt. With a 4 GiB limit, part 1 finished in 3.17 s. A one-second CPU sample during part 2 showed time in the A* search used to evaluate individual endpoint pairs. The other disabled live test, 2023 Day 21, returned both expected answers in 3.73 s including initialization.

The two incorrect live answers were 1,698 versus 2,430 for 2023 Day 23 part 1, and 557,789,988,450,119 versus 557,789,988,450,159 for 2023 Day 24 part 2.

## Package tests

Swift Testing discovered 1,364 tests. 483 passed, 3 failed, 868 were skipped by existing traits, and 10 were stopped during the isolated runs.

With 11 potentially unbounded tests isolated, the other 1,353 tests took **131.324 s** serially. This includes the three assertion failures and existing skipped tests. The full unfiltered suite has no measured completion time. Each of the 11 isolated tests was attempted separately with a 20 s wall-clock limit, including runner startup, and a 1,450 MiB resident-memory limit. Interrupted tests have an empty elapsed-time field in the test CSV.

| Slowest completed examples | Time |
| --- | ---: |
| 2023 Day 21 · `part2_intro5()` | 9.607 s |
| 2021 Day 21 · `part2_intro()` | 6.127 s |
| 2022 Day 19 · `part2_intro()` | 4.581 s |
| 2021 Day 23 · `part2_intro()` | 2.165 s |
| 2021 Day 23 · `part1_intro()` | 0.998 s |

## Measurement method

Each live probe used the bundled input and the calls, parameters and expected answers in the checked-in live test. Initialization and each scored call were timed separately with a monotonic clock. The two parts shared one puzzle instance, preserving lazy caches such as scanner alignment. If part 1 was stopped, part 2 was attempted with a fresh instance. Timings exclude compilation, process startup and answer comparison. The test CSV separately includes the alternate implementations exercised by the 2021 Day 1 live test.

Each phase in the solutions CSV is a single observation in milliseconds. Use repeated runs for differences below a few milliseconds. The first pass ran one puzzle at a time with a 60 s per-stage limit and a 1,450 MiB process-memory limit. The `extended` rows were retried with limits of 180 s per stage and 4 GiB. An isolated Swift Testing process could be running on another core during those retries. Stopped rows give elapsed time at cutoff. The `quiet` rows were remeasured after disabling default diagnostics. The `baseline` rows use the original solver code.

All five previously noisy live solvers produced zero lines on standard output with tracing disabled. The 2022 Day 22 live run alone had written 15,529 lines. On its part 2 example, enabling `AOC_TRACE=1` restored 29 movement lines. Assertion failures remain visible in quiet test mode.

### Alternative implementations for 2021 Day 1

Median live-input time across six runs, rotating call order. All six implementations returned the expected answers. The main table times the canonical methods, which use the functional implementations.

| Implementation | Part 1 | Part 2 |
| --- | ---: | ---: |
| Imperative | 1.243 ms | 1.990 ms |
| Functional | 1.849 ms | 1.722 ms |
| Lazy | 1.668 ms | 1.276 ms |

## Where to optimize

| Puzzle | First change to try |
| --- | --- |
| [2023 Day 8, Haunted Wasteland](../Events/2023/Day08/Day08.swift) | Follow the single next route directly. The current DFS yields a vertex when it finishes exploring its descendants. Including the absolute step count in the vertex gives every step a new identity, so even a short cycle has no finished descendant. Track the node and the offset in the instruction sequence to detect a repeated state. |
| [2023 Day 25, Snowverload](../Events/2023/Day25/Day25.swift) | Store each newly reached vertex's actual predecessor during the augmenting-path search and exclude the source from candidate sinks. Currently every neighbor inherits the previous predecessor, which begins as nil. The path reconstruction loop can then repeatedly visit the same sink. |
| [2024 Day 17, Chronospatial Computer](../Events/2024/Day17/Day17.swift) | Build candidates one octal digit at a time and require a match against the next, longer program suffix. In the example, zero emits the one-element suffix and the outer loop accepts zero again. Keep all candidates for a suffix until the next digit distinguishes them. |
| [2022 Day 16, Proboscidea Volcanium](../Events/2022/Day16/Day16.swift) | Record the best pressure a single actor can release for each set of opened valves. Combine disjoint sets for the elephant. The current recursion starts a fresh search for the second actor at every branch of the first search. |
| [2024 Day 20, Race Condition](../Events/2024/Day20/Day20.swift) | Index the track by distance. For each cheat start, enumerate endpoints within Manhattan distance 2 or 20 and compare the saving. The live track has 9,317 cells, yielding 43,398,586 unordered pairs before the current distance filter. A cheat can cross walls, so each endpoint pair has a directly computable cost. |
| [2021 Day 15, Chiton](../Events/2021/Day15/Day15.swift) | Run Dijkstra over grid coordinates with a minimum-priority queue. Compute each tiled risk on demand. The expanded live map is 500 × 500, and the current solver builds a GameplayKit graph with a node and delegate per cell. |
| [2021 Day 19, Beacon Scanner](../Events/2021/Day19/Day19.swift) | For each rotation, count translation vectors between beacon pairs. Twelve votes identify an alignment. The current solver rescans all rotated beacons for each candidate translation. Cache the 24 rotations per scanner. |
| [2021 Day 21, Dirac Dice](../Events/2021/Day21/Day21.swift) | Memoize the win counts by player positions, scores, and whose turn it is. This benefits both the example and the live run, which currently enumerate equivalent game states repeatedly. |
| [2023 Day 22, Sand Slabs](../Events/2023/Day22/Day22.swift) | Record which bricks support each other during the first settling pass. For part 2, walk the support graph after each removal. The current solver settles the other bricks again for each candidate. |
| [2023 Day 21, Step Counter](../Events/2023/Day21/Day21.swift) | Collect shortest distances once and count positions with the required step parity. For large distances on the repeating garden, check the growth sequence at matching tile offsets before extrapolating. The current search stores a whole reachable set as each BFS vertex. |

## Repeating a measurement

Build in release mode and run a single suite serially. Swift Testing's event stream contains the time each individual test started and finished.

```sh
swift test -q -c release --disable-xctest --no-parallel \
  --filter 'AoC_2021_Tests.Day15/' \
  --event-stream-output-path /tmp/chiton-tests.jsonl
python3 Benchmarks/test_timings.py /tmp/chiton-tests.jsonl
```

The CSV reader uses Python 3.10 or later. A failed assertion retains its timing. A skipped or interrupted test has an empty elapsed-time field. A live test runs the day's assertions together, so its duration includes setup and both parts.

To inspect solver diagnostics, prefix the Swift command with `AOC_TRACE=1`. Measure with that variable unset.
