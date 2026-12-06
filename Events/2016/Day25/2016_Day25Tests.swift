import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day25

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day25 {
        @Test
        func repeatingClockSignal() throws {
            let problem = try CurrentPuzzle("""
            out 0
            out a
            jnz 1 -2
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 198)
        }
    }
}
