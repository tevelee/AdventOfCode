import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day15
extension CurrentPuzzle: Puzzle {}

private struct Day15 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("0,3,6")
        #expect(problem.solvePart1() == 436)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("0,3,6")
        #expect(problem.solvePart2() == 175_594)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 1280)
        #expect(problem.solvePart2() == 651_639)
    }
}
