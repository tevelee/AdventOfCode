import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day23

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day23 {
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

        @Test
        func twelveEggs() throws {
            let problem = try CurrentPuzzle("inc a")
            #expect(problem.solvePart2() == 13)
        }

        @Test
        func selfToggleTakesEffectOnNextVisit() throws {
            let problem = try CurrentPuzzle("""
            cpy 0 a
            tgl a
            inc b
            cpy b c
            dec c
            jnz c 2
            jnz 1 -5
            """)
            #expect(problem.solvePart1() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 12_000)
            #expect(problem.solvePart2() == 479_008_560)
        }
    }
}
