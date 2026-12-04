import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day19
extension CurrentPuzzle: Puzzle {}

private struct Day19 {
    private let example: Input = """
         |
         |  +--+
         A  |  C
     F---|----E|--+
         |  |  |  D
         +B-+  +--+
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == "ABCDEF")
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 38)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == "VEBTPXCHLI")
        #expect(problem.solvePart2() == 18_702)
    }
}
