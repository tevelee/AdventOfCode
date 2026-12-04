import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day22
extension CurrentPuzzle: Puzzle {}

private struct Day22 {
    private let example: Input = """
    Player 1:
    9
    2
    6
    3
    1

    Player 2:
    5
    8
    4
    7
    10
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 306)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 291)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 33_393)
        #expect(problem.solvePart2() == 31_963)
    }
}
