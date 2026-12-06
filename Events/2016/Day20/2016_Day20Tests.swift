import AoC_2016
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day20

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day20 {
        private let example: Input = """
        5-8
        0-2
        4-7
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(maximumAddress: 9) == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 22_887_907)
            #expect(problem.solvePart2(maximumAddress: 4_294_967_295) == 109)
        }
    }
}
