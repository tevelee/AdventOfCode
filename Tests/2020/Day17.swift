import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day17
extension CurrentPuzzle: Puzzle {}

private struct Day17 {
    private let example: Input = """
    .#.
    ..#
    ###
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 112)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 848)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 218)
        #expect(problem.solvePart2() == 1908)
    }
}
