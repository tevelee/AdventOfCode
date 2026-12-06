import AoC_2026

func register2026() {
    PuzzleBenchmark(2026, day: 1, AoC_2026_Day1.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2026, day: 2, AoC_2026_Day2.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2026, day: 3, AoC_2026_Day3.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2026, day: 4, AoC_2026_Day4.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2026, day: 5, AoC_2026_Day5.init).measure(
        part1: { $0.solvePart1() },
        part2: { $0.solvePart2() }
    )
    PuzzleBenchmark(2026, day: 6, AoC_2026_Day6.init).measure(
        part1: { try $0.solvePart1() },
        part2: {
            try $0.solvePart2(
                light: 2026,
                references: [1: .init(47, 30), 2: .init(29, 59), 3: .init(56, 35)]
            )
        }
    )
}
