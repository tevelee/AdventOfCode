import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day1
extension CurrentPuzzle: Puzzle {}

private struct Day1 {
    private let example: Input = """
    +1
    -2
    +3
    +1
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 3)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 547)
        #expect(problem.solvePart2() == 76414)
    }
}
