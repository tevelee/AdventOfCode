import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day15

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        private let example: Input = """
        Generator A starts with 65
        Generator B starts with 8921
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(pairs: 40_000_000) == 588)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(pairs: 5_000_000) == 309)
        }

        @Test
        func firstFivePairs() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(pairs: 5) == 1)
        }

        @Test
        func firstFilteredMatch() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(pairs: 1055) == 0)
            #expect(problem.solvePart2(pairs: 1056) == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(pairs: 40_000_000) == 619)
            #expect(problem.solvePart2(pairs: 5_000_000) == 290)
        }
    }
}
