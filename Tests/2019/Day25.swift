import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day25
extension CurrentPuzzle: Puzzle {}

private struct Day25 {
    // The adventure and its keypad code are both supplied by the personal Intcode program.
    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 8_401_920)
    }
}
