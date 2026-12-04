import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day14
extension CurrentPuzzle: Puzzle {}

private struct Day14 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("flqrgnkx")
        #expect(problem.solvePart1() == 8108)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("flqrgnkx")
        #expect(problem.solvePart2() == 1242)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 8148)
        #expect(problem.solvePart2() == 1180)
    }
}
