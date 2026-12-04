import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day6
extension CurrentPuzzle: Puzzle {}

private struct Day6 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("0 2 7 0")
        #expect(problem.solvePart1() == 5)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("0 2 7 0")
        #expect(problem.solvePart2() == 4)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 6681)
        #expect(problem.solvePart2() == 2392)
    }
}
