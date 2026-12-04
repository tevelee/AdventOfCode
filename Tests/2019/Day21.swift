import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day21
extension CurrentPuzzle: Puzzle {}

private struct Day21 {
    // The worked examples are SpringScript fragments. The puzzle input supplies the Intcode simulator.
    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 19_359_996)
        #expect(problem.solvePart2() == 1_143_330_711)
    }
}
