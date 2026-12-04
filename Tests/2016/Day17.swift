import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day17
extension CurrentPuzzle: Puzzle {}

private struct Day17 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("ihgpwlah")
        #expect(problem.solvePart1() == "DDRRRD")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("ihgpwlah")
        #expect(problem.solvePart2() == 370)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "DRDRULRDRD")
        #expect(problem.solvePart2() == 384)
    }
}
