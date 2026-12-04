import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day25
extension CurrentPuzzle: Puzzle {}

private struct Day25 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        0,0,0,0
        3,0,0,0
        0,3,0,0
        0,0,3,0
        0,0,0,3
        0,0,0,6
        9,0,0,0
        12,0,0,0
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 310)
    }
}
