import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("A(1x5)BC")
        #expect(problem.solvePart1() == 7)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("X(8x2)(3x3)ABCY")
        #expect(problem.solvePart1() == 18)
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("X(8x2)(3x3)ABCY")
        #expect(problem.solvePart2() == 20)
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("(27x12)(20x12)(13x14)(7x10)(1x12)A")
        #expect(problem.solvePart2() == 241_920)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 183_269)
        #expect(problem.solvePart2() == 11_317_278_863)
    }
}
