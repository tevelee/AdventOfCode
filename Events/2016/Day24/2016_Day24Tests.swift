import AoC_2016
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day24

@Suite(.disabled("Puzzle solution pending"))
private struct Day24 {
    private let example: Input = """
    ###########
    #0.1.....2#
    #.#######.#
    #4.......3#
    ###########
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 14)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 20)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 448)
        #expect(problem.solvePart2() == 672)
    }
}
