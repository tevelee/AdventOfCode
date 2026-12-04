import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day8
extension CurrentPuzzle: Puzzle {}

private struct Day8 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("123456789012")
        #expect(problem.solvePart1(width: 3, height: 2) == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2500)
        #expect(problem.solvePart2() == "CYUAH")
    }
}
