import AoC_2016
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2016_Day19

@Suite(.disabled("Puzzle solution pending"))
private struct Day19 {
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
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 1_830_117)
        #expect(problem.solvePart2() == 1_417_887)
    }
}
