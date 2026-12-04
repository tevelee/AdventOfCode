import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day3
extension CurrentPuzzle: Puzzle {}

private struct Day3 {
    private let example: Input = """
    R8,U5,L5,D3
    U7,R6,D4,L4
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 6)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == 30)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 2180)
        #expect(problem.solvePart2() == 112_316)
    }
}
