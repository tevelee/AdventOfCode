import AoC_2015
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day17

@Suite(.disabled("Puzzle solution pending"))
private struct Day17 {
    private let example: Input = """
    20
    15
    10
    5
    5
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1(liters: 25) == 4)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2(liters: 25) == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1(liters: 150) == 1638)
        #expect(problem.solvePart2(liters: 150) == 17)
    }
}
