import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day4

extension Year2025 {
    struct Day4 {
        private let example: Input = """
        ..@@.@@@@.
        @@@.@.@.@@
        @@@@@.@.@@
        @.@@@@..@.
        @@.@@@@.@@
        .@@@@@@@.@
        .@.@.@.@@@
        @.@@@.@@@@
        .@@@@@@@@.
        @.@.@@@.@.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 13)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 43)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_441)
            #expect(problem.solvePart2() == 9_050)
        }
    }
}
