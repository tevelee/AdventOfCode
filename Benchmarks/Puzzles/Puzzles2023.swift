import AoC_2023

func register2023() {
    PuzzleBenchmark(2023, day: 1, AoC_2023_Day1.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 2, AoC_2023_Day2.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 3, AoC_2023_Day3.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 4, AoC_2023_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 5, AoC_2023_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 6, AoC_2023_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 7, AoC_2023_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 8, AoC_2023_Day8.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 9, AoC_2023_Day9.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 10, AoC_2023_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 11, AoC_2023_Day11.init).measure(
        part1: { $0.solve(expansionSize: 2) },
        part2: { $0.solve(expansionSize: 1_000_000) }
    )
    PuzzleBenchmark(2023, day: 12, AoC_2023_Day12.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 13, AoC_2023_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 14, AoC_2023_Day14.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 15, AoC_2023_Day15.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 16, AoC_2023_Day16.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 17, AoC_2023_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 18, AoC_2023_Day18.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 19, AoC_2023_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 20, AoC_2023_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 21, AoC_2023_Day21.init).measure(
        part1: { $0.solvePart1(steps: 64) },
        part2: { $0.solvePart2(steps: 26_501_365) }
    )
    PuzzleBenchmark(2023, day: 22, AoC_2023_Day22.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 23, AoC_2023_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 24, AoC_2023_Day24.init).measure(
        part1: { $0.solvePart1(200_000_000_000_000...400_000_000_000_000) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2023, day: 25, AoC_2023_Day25.init).measure(
        part1: { $0.solve() }
    )
}
