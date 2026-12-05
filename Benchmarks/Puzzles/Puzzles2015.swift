import AoC_2015

func register2015() {
    PuzzleBenchmark(2015, day: 1, AoC_2015_Day1.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 2, AoC_2015_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 3, AoC_2015_Day3.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 4, AoC_2015_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 5, AoC_2015_Day5.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 6, AoC_2015_Day6.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 7, AoC_2015_Day7.init).measure(
        part1: { $0.solvePart1(wire: "a") },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 8, AoC_2015_Day8.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 9, AoC_2015_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 10, AoC_2015_Day10.init).measure(
        part1: { $0.solvePart1(iterations: 40) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 11, AoC_2015_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 12, AoC_2015_Day12.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 13, AoC_2015_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 14, AoC_2015_Day14.init).measure(
        part1: { $0.solvePart1(seconds: 2503) },
        part2: { $0.solvePart2(seconds: 2503) }
    )
    PuzzleBenchmark(2015, day: 15, AoC_2015_Day15.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 16, AoC_2015_Day16.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 17, AoC_2015_Day17.init).measure(
        part1: { $0.solvePart1(liters: 150) },
        part2: { $0.solvePart2(liters: 150) }
    )
    PuzzleBenchmark(2015, day: 18, AoC_2015_Day18.init).measure(
        part1: { $0.solvePart1(steps: 100) },
        part2: { $0.solvePart2(steps: 100) }
    )
    PuzzleBenchmark(2015, day: 19, AoC_2015_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 20, AoC_2015_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 21, AoC_2015_Day21.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 22, AoC_2015_Day22.init).measure(
        part1: { $0.solvePart1(hitPoints: 50, mana: 500) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 23, AoC_2015_Day23.init).measure(
        part1: { $0.solvePart1(register: "b") },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 24, AoC_2015_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2015, day: 25, AoC_2015_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
