import AoC_2018

func register2018() {
    PuzzleBenchmark(2018, day: 1, AoC_2018_Day1.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 2, AoC_2018_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 3, AoC_2018_Day3.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 4, AoC_2018_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 5, AoC_2018_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 6, AoC_2018_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(distanceLimit: 10_000) }
    )
    PuzzleBenchmark(2018, day: 7, AoC_2018_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(workers: 5, baseDuration: 60) }
    )
    PuzzleBenchmark(2018, day: 8, AoC_2018_Day8.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 9, AoC_2018_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 10, AoC_2018_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 11, AoC_2018_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 12, AoC_2018_Day12.init).measure(
        part1: { $0.solvePart1(generations: 20) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 13, AoC_2018_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 14, AoC_2018_Day14.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 15, AoC_2018_Day15.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 16, AoC_2018_Day16.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 17, AoC_2018_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 18, AoC_2018_Day18.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 19, AoC_2018_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 20, AoC_2018_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(minimumDoors: 1000) }
    )
    PuzzleBenchmark(2018, day: 21, AoC_2018_Day21.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 22, AoC_2018_Day22.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 23, AoC_2018_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 24, AoC_2018_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2018, day: 25, AoC_2018_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
