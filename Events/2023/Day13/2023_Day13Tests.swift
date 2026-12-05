import AoC_2023
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2023_Day13

private struct Day13 {
    private let example: Input = """
    #.##..##.
    ..#.##.#.
    ##......#
    ##......#
    ..#.##.#.
    ..##..##.
    #.#.##.#.

    #...##..#
    #....#..#
    ..##..###
    #####.##.
    #####.##.
    ..##..###
    #....#..#
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 405)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 400)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 31_265)
        #expect(problem.solvePart2() == 39_359)
    }
}
