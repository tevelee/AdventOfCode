import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day13
extension CurrentPuzzle: Puzzle {}

private struct Day13 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("10")
        #expect(problem.solvePart1(targetX: 7, targetY: 4) == 11)
    }

    @Test
    func part2_includesStartingLocation() throws {
        let problem = try CurrentPuzzle("10")
        #expect(problem.solvePart2(steps: 0) == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 82)
        #expect(problem.solvePart2() == 138)
    }
}
