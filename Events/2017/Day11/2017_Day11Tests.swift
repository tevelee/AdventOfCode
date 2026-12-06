import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day11

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day11 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("ne,ne,sw,sw")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("se,sw,se,sw,sw")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("ne,ne,sw,sw")
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func straightLine() throws {
            let problem = try CurrentPuzzle("ne,ne,ne")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func southEastShortcut() throws {
            let problem = try CurrentPuzzle("ne,ne,s,s")
            #expect(problem.solvePart1() == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 773)
            #expect(problem.solvePart2() == 1560)
        }
    }
}
