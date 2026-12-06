import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day17

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day17 {
        private let example: Input = """
        x=495, y=2..7
        y=7, x=495..501
        x=501, y=3..7
        x=498, y=2..4
        x=506, y=1..2
        x=498, y=10..13
        x=504, y=10..13
        y=13, x=498..504
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 57)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 29)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 37_858)
            #expect(problem.solvePart2() == 30_410)
        }
    }
}
