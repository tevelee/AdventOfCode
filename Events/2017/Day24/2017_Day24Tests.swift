import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day24

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day24 {
        private let example: Input = """
        0/2
        2/2
        2/3
        3/4
        3/5
        0/1
        10/1
        9/10
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 31)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 19)
        }

        @Test
        func threeComponentBridge() throws {
            let problem = try CurrentPuzzle("0/3\n3/7\n7/4")
            #expect(problem.solvePart1() == 24)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1511)
            #expect(problem.solvePart2() == 1471)
        }
    }
}
