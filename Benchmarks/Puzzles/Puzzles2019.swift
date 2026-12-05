import AoC_2019

func register2019() {
    PuzzleBenchmark(2019, day: 1, AoC_2019_Day1.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 2, AoC_2019_Day2.init).measure(
        part1: { $0.solvePart1(noun: 12, verb: 2) },
        part2: { $0.solvePart2(target: 19_690_720) }
    )
    PuzzleBenchmark(2019, day: 3, AoC_2019_Day3.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 4, AoC_2019_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 5, AoC_2019_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(input: 5) }
    )
    PuzzleBenchmark(2019, day: 6, AoC_2019_Day6.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 7, AoC_2019_Day7.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 8, AoC_2019_Day8.init).measure(
        part1: { $0.solvePart1(width: 25, height: 6) },
        part2: { $0.solvePart2(width: 25, height: 6) }
    )
    PuzzleBenchmark(2019, day: 9, AoC_2019_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 10, AoC_2019_Day10.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(vaporized: 200) }
    )
    PuzzleBenchmark(2019, day: 11, AoC_2019_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 12, AoC_2019_Day12.init).measure(
        part1: { $0.solvePart1(steps: 1000) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 13, AoC_2019_Day13.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 14, AoC_2019_Day14.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 15, AoC_2019_Day15.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 16, AoC_2019_Day16.init).measure(
        part1: { $0.solvePart1(phases: 100) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 17, AoC_2019_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 18, AoC_2019_Day18.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 19, AoC_2019_Day19.init).measure(
        part1: { $0.solvePart1(scanSize: 50) },
        part2: { $0.solvePart2(squareSize: 100) }
    )
    PuzzleBenchmark(2019, day: 20, AoC_2019_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 21, AoC_2019_Day21.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 22, AoC_2019_Day22.init).measure(
        part1: { $0.solvePart1(deckSize: 10_007, card: 2019) },
        part2: { $0.solvePart2(deckSize: 119_315_717_514_047, repetitions: 101_741_582_076_661, position: 2020) }
    )
    PuzzleBenchmark(2019, day: 23, AoC_2019_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2019, day: 24, AoC_2019_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(minutes: 200) }
    )
    PuzzleBenchmark(2019, day: 25, AoC_2019_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
