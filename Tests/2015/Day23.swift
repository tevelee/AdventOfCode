import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day23
extension CurrentPuzzle: Puzzle {}

private struct Day23 {
    @Test
    func exampleUsingResultRegister() throws {
        let problem = try CurrentPuzzle("""
        inc b
        jio b, +2
        tpl b
        inc b
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 184)
        #expect(problem.solvePart2() == 231)
    }
}
