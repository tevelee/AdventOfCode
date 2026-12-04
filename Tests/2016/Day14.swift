import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day14
extension CurrentPuzzle: Puzzle {}

private struct Day14 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("abc")
        #expect(problem.solvePart1() == 22_728)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("abc")
        #expect(problem.solvePart2() == 22_551)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 18_626)
        #expect(problem.solvePart2() == 20_092)
    }
}
