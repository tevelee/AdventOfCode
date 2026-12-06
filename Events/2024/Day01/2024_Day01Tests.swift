import AoC_2024
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2024_Day1

extension Year2024 {
    struct Day1 {
        private let example: Input = """
        3   4
        4   3
        2   5
        1   3
        3   9
        3   3
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 11)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 31)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2_375_403)
            #expect(problem.solvePart2() == 23_082_277)
        }
    }
}
