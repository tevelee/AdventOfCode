import AoC_2017

func register2017() {
    PuzzleBenchmark(2017, day: 1, AoC_2017_Day1.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 2, AoC_2017_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 3, AoC_2017_Day3.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 4, AoC_2017_Day4.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 5, AoC_2017_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 6, AoC_2017_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 7, AoC_2017_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 8, AoC_2017_Day8.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 9, AoC_2017_Day9.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 10, AoC_2017_Day10.init).measure(
        part1: { $0.solvePart1(listSize: 256) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 11, AoC_2017_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 12, AoC_2017_Day12.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 13, AoC_2017_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 14, AoC_2017_Day14.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 15, AoC_2017_Day15.init).measure(
        part1: { $0.solvePart1(pairs: 40_000_000) },
        part2: { $0.solvePart2(pairs: 5_000_000) }
    )
    PuzzleBenchmark(2017, day: 16, AoC_2017_Day16.init).measure(
        part1: { $0.solvePart1(programs: "abcdefghijklmnop") },
        part2: { $0.solvePart2(programs: "abcdefghijklmnop", dances: 1_000_000_000) }
    )
    PuzzleBenchmark(2017, day: 17, AoC_2017_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(insertions: 50_000_000) }
    )
    PuzzleBenchmark(2017, day: 18, AoC_2017_Day18.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 19, AoC_2017_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 20, AoC_2017_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 21, AoC_2017_Day21.init).measure(
        part1: { $0.solvePart1(iterations: 5) },
        part2: { $0.solvePart2(iterations: 18) }
    )
    PuzzleBenchmark(2017, day: 22, AoC_2017_Day22.init).measure(
        part1: { $0.solvePart1(bursts: 10_000) },
        part2: { $0.solvePart2(bursts: 10_000_000) }
    )
    PuzzleBenchmark(2017, day: 23, AoC_2017_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 24, AoC_2017_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2017, day: 25, AoC_2017_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
