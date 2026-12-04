import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day10
extension CurrentPuzzle: Puzzle {}

private struct Day10 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("1")
        #expect(problem.solvePart1(iterations: 5) == 6)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 492_982)
        #expect(problem.solvePart2() == 6_989_950)
    }
}
