import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("9 players; last marble is worth 25 points")
        #expect(problem.solvePart1() == 32)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("10 players; last marble is worth 1618 points")
        #expect(problem.solvePart1() == 8317)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 382_055)
        #expect(problem.solvePart2() == 3_133_277_384)
    }
}
