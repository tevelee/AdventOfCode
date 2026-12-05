import AoC_2017
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day13

@Suite(.disabled("Puzzle solution pending"))
private struct Day13 {
    private let example: Input = """
    0: 3
    1: 2
    4: 4
    6: 4
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 24)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 10)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 1588)
        #expect(problem.solvePart2() == 3_865_118)
    }
}
