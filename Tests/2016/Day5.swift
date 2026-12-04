import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("abc")
        #expect(problem.solvePart1() == "18f47a30")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("abc")
        #expect(problem.solvePart2() == "05ace8e3")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "2414bc77")
        #expect(problem.solvePart2() == "437e60fc")
    }
}
