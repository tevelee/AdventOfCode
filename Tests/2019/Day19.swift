import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day19
extension CurrentPuzzle: Puzzle {}

private struct Day19 {
    // Report a beam at every nonnegative coordinate with x <= y.
    private let triangularBeam: Input = "3,20,3,21,7,21,20,22,1008,22,0,22,4,22,99"

    @Test
    func countsHalfOfSurveyIncludingDiagonal() throws {
        let problem = try CurrentPuzzle(triangularBeam)
        #expect(problem.solvePart1() == 1275)
    }

    @Test
    func firstSquareStartsAtRow99() throws {
        let problem = try CurrentPuzzle(triangularBeam)
        #expect(problem.solvePart2() == 99)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 231)
        #expect(problem.solvePart2() == 9_210_745)
    }
}
