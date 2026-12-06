import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day5

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day5 {
        private let example: Input = """
        0
        3
        0
        1
        -3
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 10)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 381_680)
            #expect(problem.solvePart2() == 29_717_847)
        }
    }
}
