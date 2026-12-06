import AoC_2016
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day15

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day15 {
        private let example: Input = """
        Disc #1 has 5 positions; at time=0, it is at position 4.
        Disc #2 has 2 positions; at time=0, it is at position 1.
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 5)
        }

        @Test
        func part2_extraDisc() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 85)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 203_660)
            #expect(problem.solvePart2() == 2_408_135)
        }
    }
}
