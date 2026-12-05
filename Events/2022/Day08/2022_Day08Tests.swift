import AoC_2022
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2022_Day8

private struct Day8 {
    private let example: Input = """
    30373
    25512
    65332
    33549
    35390
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 21)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 8)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 1796)
        #expect(problem.solvePart2() == 288_120)
    }
}
