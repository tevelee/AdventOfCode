import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day18

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day18 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("..^^.")
            #expect(problem.solvePart1(rows: 3) == 6)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(".^^.^.^^^^")
            #expect(problem.solvePart1(rows: 10) == 38)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(".^^.^.^^^^")
            #expect(problem.solvePart2(rows: 10) == 38)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(rows: 40) == 1974)
            #expect(problem.solvePart2(rows: 400_000) == 19_991_126)
        }
    }
}
