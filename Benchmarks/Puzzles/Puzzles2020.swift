import AoC_2020

func register2020() {
    PuzzleBenchmark(2020, day: 1, AoC_2020_Day1.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 2, AoC_2020_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 3, AoC_2020_Day3.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 4, AoC_2020_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 5, AoC_2020_Day5.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 6, AoC_2020_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 7, AoC_2020_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 8, AoC_2020_Day8.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 9, AoC_2020_Day9.init).measure(
        part1: { $0.solvePart1(preambleLength: 25) },
        part2: { $0.solvePart2(preambleLength: 25) }
    )
    PuzzleBenchmark(2020, day: 10, AoC_2020_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 11, AoC_2020_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 12, AoC_2020_Day12.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 13, AoC_2020_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 14, AoC_2020_Day14.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 15, AoC_2020_Day15.init).measure(
        part1: { $0.solvePart1(turn: 2020) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 16, AoC_2020_Day16.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(fieldPrefix: "departure") }
    )
    PuzzleBenchmark(2020, day: 17, AoC_2020_Day17.init).measure(
        part1: { $0.solvePart1(cycles: 6) },
        part2: { $0.solvePart2(cycles: 6) }
    )
    PuzzleBenchmark(2020, day: 18, AoC_2020_Day18.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 19, AoC_2020_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 20, AoC_2020_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 21, AoC_2020_Day21.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 22, AoC_2020_Day22.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 23, AoC_2020_Day23.init).measure(
        part1: { $0.solvePart1(moves: 100) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2020, day: 24, AoC_2020_Day24.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2(days: 100) }
    )
    PuzzleBenchmark(2020, day: 25, AoC_2020_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
