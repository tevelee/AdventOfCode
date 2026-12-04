import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day20
extension CurrentPuzzle: Puzzle {}

private struct Day20 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("150")
        #expect(problem.solvePart1() == 8)
    }

    @Test
    func elevenPresentsPerElf() throws {
        let problem = try CurrentPuzzle("165")
        #expect(problem.solvePart2() == 8)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 776_160)
        #expect(problem.solvePart2() == 786_240)
    }
}
