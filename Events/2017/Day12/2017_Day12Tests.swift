import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day12

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        private let example: Input = """
        0 <-> 2
        1 <-> 1
        2 <-> 0, 3, 4
        3 <-> 2, 4
        4 <-> 2, 3, 6
        5 <-> 6
        6 <-> 4, 5
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 152)
            #expect(problem.solvePart2() == 186)
        }
    }
}
