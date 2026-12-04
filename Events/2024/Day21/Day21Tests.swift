import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day21
extension CurrentPuzzle: Puzzle {}

private struct Day21 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        029A
        980A
        179A
        456A
        379A
        """)
        #expect(problem.solvePart1() == 126_384)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 157_892)
        #expect(problem.solvePart2() == 197_015_606_336_332)
    }
}
