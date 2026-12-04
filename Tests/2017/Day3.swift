import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day3
extension CurrentPuzzle: Puzzle {}

private struct Day3 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("12")
        #expect(problem.solvePart1() == 3)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("1024")
        #expect(problem.solvePart1() == 31)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("747")
        #expect(problem.solvePart2() == 806)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 552)
        #expect(problem.solvePart2() == 330_785)
    }
}
