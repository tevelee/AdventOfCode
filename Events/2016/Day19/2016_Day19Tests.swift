import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day19

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day19 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("5")
            #expect(problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("5")
            #expect(problem.solvePart2() == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 1_830_117)
            #expect(problem.solvePart2() == 1_417_887)
        }
    }
}
