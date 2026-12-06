import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day4

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day4 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("abcdef")
            #expect(problem.solvePart1() == 609_043)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("pqrstuv")
            #expect(problem.solvePart1() == 1_048_970)
        }

        @Test
        func part2_sixLeadingZeroes() throws {
            let problem = try CurrentPuzzle("abcdef")
            #expect(problem.solvePart2() == 6_742_839)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 346_386)
            #expect(problem.solvePart2() == 9_958_218)
        }
    }
}
