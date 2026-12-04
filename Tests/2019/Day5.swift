import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("3,0,4,0,99")
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("3,9,7,9,10,9,4,9,99,-1,8")
        #expect(problem.solvePart2() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 12_440_243)
        #expect(problem.solvePart2() == 15_486_302)
    }
}
