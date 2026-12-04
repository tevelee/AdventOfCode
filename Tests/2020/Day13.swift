import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day13
extension CurrentPuzzle: Puzzle {}

private struct Day13 {
    private let example: Input = """
    939
    7,13,x,x,59,x,31,19
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 295)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 1_068_781)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2045)
        #expect(problem.solvePart2() == 402_251_700_208_309)
    }
}
