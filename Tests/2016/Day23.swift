import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day23
extension CurrentPuzzle: Puzzle {}

private struct Day23 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        cpy 2 a
        tgl a
        tgl a
        tgl a
        cpy 1 a
        dec a
        dec a
        """)
        #expect(problem.solvePart1() == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 12_000)
        #expect(problem.solvePart2() == 479_008_560)
    }
}
