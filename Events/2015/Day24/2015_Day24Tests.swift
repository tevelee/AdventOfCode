import AoC_2015
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day24

@Suite(.disabled("Puzzle solution pending"))
private struct Day24 {
    private let example: Input = """
    1
    2
    3
    4
    5
    7
    8
    9
    10
    11
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 99)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 44)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 10_439_961_859)
        #expect(problem.solvePart2() == 72_050_269)
    }
}
