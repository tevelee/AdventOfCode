import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day18
extension CurrentPuzzle: Puzzle {}

private struct Day18 {
    private let example: Input = """
    .#.#.#
    ...##.
    #....#
    ..#...
    #.#..#
    ####..
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(steps: 4) == 4)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(steps: 5) == 17)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 1061)
        #expect(problem.solvePart2() == 1006)
    }
}
