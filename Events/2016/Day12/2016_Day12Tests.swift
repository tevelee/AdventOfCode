import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day12

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("""
            cpy 41 a
            inc a
            inc a
            dec a
            jnz a 2
            dec a
            """)
            #expect(problem.solvePart1() == 42)
        }

        @Test
        func part2_initialRegisterC() throws {
            let problem = try CurrentPuzzle("cpy c a")
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 317_993)
            #expect(problem.solvePart2() == 9_227_647)
        }
    }
}
