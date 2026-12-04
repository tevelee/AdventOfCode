import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day16
extension CurrentPuzzle: Puzzle {}

private struct Day16 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        Before: [3, 2, 1, 1]
        9 2 1 2
        After:  [3, 2, 2, 1]
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 500)
        #expect(problem.solvePart2() == 533)
    }
}
