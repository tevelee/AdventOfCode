import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day15
extension CurrentPuzzle: Puzzle {}

private struct Day15 {
    private let example: Input = """
    Generator A starts with 65
    Generator B starts with 8921
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 588)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 309)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 619)
        #expect(problem.solvePart2() == 290)
    }
}
