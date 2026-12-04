import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day5
extension CurrentPuzzle: Puzzle {}

private struct Day5 {
    private let example: Input = """
    3-5
    10-14
    16-20
    12-18

    1
    5
    8
    11
    17
    32
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 3)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 14)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 607)
        #expect(problem.solvePart2() == 342_433_357_244_012)
    }
}
