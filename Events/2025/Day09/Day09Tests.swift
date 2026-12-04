import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day9
extension CurrentPuzzle: Puzzle {}

private struct Day9 {
    private let example: Input = """
    7,1
    11,1
    11,7
    9,7
    9,5
    2,5
    2,3
    7,3
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 50)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 24)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 4_733_727_792)
        #expect(problem.solvePart2() == 1_566_346_198)
    }
}
