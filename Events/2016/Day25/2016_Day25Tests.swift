import AoC_2016
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2016_Day25

private struct Day25 {
    @Test
    func repeatingClockSignal() throws {
        let problem = try CurrentPuzzle("""
        out 0
        out a
        jnz 1 -2
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func silentLoopsDoNotProduceAClockSignal() throws {
        let problem = try CurrentPuzzle("""
        cpy a b
        dec b
        jnz b 2
        jnz 1 0
        out 0
        out 1
        jnz 1 -2
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 198)
    }
}
