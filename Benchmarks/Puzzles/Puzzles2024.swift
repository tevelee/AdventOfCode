import AoC_2024

func register2024() {
    PuzzleBenchmark(2024, day: 1, AoC_2024_Day1.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 2, AoC_2024_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 3, AoC_2024_Day3.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 4, AoC_2024_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 5, AoC_2024_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 6, AoC_2024_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 7, AoC_2024_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 8, AoC_2024_Day8.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 9, AoC_2024_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 10, AoC_2024_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 11, AoC_2024_Day11.init).measure(
        part1: { $0.solve(times: 25) },
        part2: { $0.solve(times: 75) }
    )
    PuzzleBenchmark(2024, day: 12, AoC_2024_Day12.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 13, AoC_2024_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 14, AoC_2024_Day14.init).measure(
        part1: { $0.solvePart1(width: 101, height: 103) },
        part2: { $0.solvePart2(width: 101, height: 103) }
    )
    PuzzleBenchmark(2024, day: 15, AoC_2024_Day15.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 16, AoC_2024_Day16.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 17, AoC_2024_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 18, { try AoC_2024_Day18($0, range: 0...70) }).measure(
        part1: { $0.solvePart1(limit: 1024) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 19, AoC_2024_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 20, AoC_2024_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 21, AoC_2024_Day21.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 22, AoC_2024_Day22.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 23, AoC_2024_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 24, AoC_2024_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2024, day: 25, AoC_2024_Day25.init).measure(
        part1: { $0.solve() }
    )
}
