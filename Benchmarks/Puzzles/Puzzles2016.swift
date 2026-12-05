import AoC_2016

func register2016() {
    PuzzleBenchmark(2016, day: 1, AoC_2016_Day1.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 2, AoC_2016_Day2.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 3, AoC_2016_Day3.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 4, AoC_2016_Day4.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2(roomName: "northpole object storage") }
    )
    PuzzleBenchmark(2016, day: 5, AoC_2016_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 6, AoC_2016_Day6.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 7, AoC_2016_Day7.init).measure(
        part1: { try await $0.solvePart1() },
        part2: { try await $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 8, AoC_2016_Day8.init).measure(
        part1: { try await $0.solvePart1(width: 50, height: 6) },
        part2: { try await $0.solvePart2(width: 50, height: 6) }
    )
    PuzzleBenchmark(2016, day: 9, AoC_2016_Day9.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 10, AoC_2016_Day10.init).measure(
        part1: { $0.solvePart1(comparing: 17, and: 61) },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 11, AoC_2016_Day11.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 12, AoC_2016_Day12.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 13, AoC_2016_Day13.init).measure(
        part1: { $0.solvePart1(targetX: 31, targetY: 39) },
        part2: { $0.solvePart2(steps: 50) }
    )
    PuzzleBenchmark(2016, day: 14, AoC_2016_Day14.init).measure(
        part1: { $0.solvePart1(key: 64) },
        part2: { $0.solvePart2(key: 64) }
    )
    PuzzleBenchmark(2016, day: 15, AoC_2016_Day15.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 16, AoC_2016_Day16.init).measure(
        part1: { $0.solvePart1(diskLength: 272) },
        part2: { $0.solvePart2(diskLength: 35_651_584) }
    )
    PuzzleBenchmark(2016, day: 17, AoC_2016_Day17.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 18, AoC_2016_Day18.init).measure(
        part1: { $0.solvePart1(rows: 40) },
        part2: { $0.solvePart2(rows: 400_000) }
    )
    PuzzleBenchmark(2016, day: 19, AoC_2016_Day19.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 20, AoC_2016_Day20.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2(maximumAddress: 4_294_967_295) }
    )
    PuzzleBenchmark(2016, day: 21, AoC_2016_Day21.init).measure(
        part1: { $0.solvePart1(password: "abcdefgh") },
        part2: { $0.solvePart2(scrambled: "fbgdceah") }
    )
    PuzzleBenchmark(2016, day: 22, AoC_2016_Day22.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 23, AoC_2016_Day23.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 24, AoC_2016_Day24.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2016, day: 25, AoC_2016_Day25.init).measure(
        part1: { $0.solvePart1() }
    )
}
