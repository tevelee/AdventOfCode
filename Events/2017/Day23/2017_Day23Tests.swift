import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day23

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
        @Test
        func countsExecutedMultiplications() throws {
            let problem = try CurrentPuzzle("""
            set b 2
            mul b 3
            jnz b 2
            mul b 5
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func returnsRegisterH() throws {
            let problem = try CurrentPuzzle("""
            set h a
            mul h 7
            """)
            #expect(problem.solvePart2() == 7)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 3025)
            #expect(problem.solvePart2() == 915)
        }
    }
}
