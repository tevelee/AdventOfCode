import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("dabAcCaCBAcCcaDA")
        #expect(problem.solvePart1() == 10)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("dabAcCaCBAcCcaDA")
        #expect(problem.solvePart2() == 4)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 9238)
        #expect(problem.solvePart2() == 4052)
    }
}
