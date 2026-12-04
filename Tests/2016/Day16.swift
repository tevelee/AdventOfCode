import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day16
extension CurrentPuzzle: Puzzle {}

private struct Day16 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("10000")
        #expect(problem.solvePart1(diskLength: 20) == "01100")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "10010101010011101")
        #expect(problem.solvePart2() == "01100111101101111")
    }
}
