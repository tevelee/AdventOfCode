import AoC_2025

func register2025() {
    PuzzleBenchmark(2025, day: 1, AoC_2025_Day1.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 2, AoC_2025_Day2.init).measure(
        part1: { await $0.solvePart1() },
        part2: { await $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 3, AoC_2025_Day3.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 4, AoC_2025_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 5, AoC_2025_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 6, AoC_2025_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 7, AoC_2025_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 8, AoC_2025_Day8.init).measure(
        part1: { $0.solvePart1(until: 1000) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 9, AoC_2025_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 10, AoC_2025_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 11, AoC_2025_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2025, day: 12, AoC_2025_Day12.init).measure(
        part1: { $0.solvePart1() }
    )
}
