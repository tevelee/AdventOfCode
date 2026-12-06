import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day24

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day24 {
        private let example: Input = """
        ....#
        #..#.
        #..##
        ..#..
        #....
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 2_129_920)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2(minutes: 10) == 99)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 26_840_049)
            #expect(problem.solvePart2(minutes: 200) == 1995)
        }
    }
}
