import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day5

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day5 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart1() == "18f47a30")
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart2() == "05ace8e3")
        }

        @Test
        func firstThreePasswordCharacters() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.password(through: 3_231_929, positional: false) == "1")
            #expect(problem.password(through: 5_017_308, positional: false) == "18")
            #expect(problem.password(through: 5_278_568, positional: false) == "18f")
        }

        @Test
        func partialPositionalPassword() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.password(through: 3_231_929, positional: true) == "_5______")
            #expect(problem.password(through: 5_017_308, positional: true) == "_5______")
            #expect(problem.password(through: 5_357_525, positional: true) == "_5__e___")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "2414bc77")
            #expect(problem.solvePart2() == "437e60fc")
        }
    }
}
