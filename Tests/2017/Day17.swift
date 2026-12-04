import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day17
extension CurrentPuzzle: Puzzle {}

private struct Day17 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("3")
        #expect(problem.solvePart1() == 638)
    }

    @Test
    func part2_afterNineInsertions() throws {
        let problem = try CurrentPuzzle("3")
        #expect(problem.solvePart2(insertions: 9) == 9)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 1547)
        #expect(problem.solvePart2() == 31_154_878)
    }
}
