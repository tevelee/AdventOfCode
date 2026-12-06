import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day5

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day5 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("dabAcCaCBAcCcaDA")
            #expect(problem.solvePart1() == 10)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("dabAcCaCBAcCcaDA")
            #expect(problem.solvePart2() == 4)
        }

        @Test
        func singleReaction() throws {
            let problem = try CurrentPuzzle("aA")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func chainReaction() throws {
            let problem = try CurrentPuzzle("abBA")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func alternatingTypes() throws {
            let problem = try CurrentPuzzle("abAB")
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func equalPolarity() throws {
            let problem = try CurrentPuzzle("aabAAB")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func removingA() throws {
            let problem = try CurrentPuzzle("dbcCCBcCcD")
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func removingB() throws {
            let problem = try CurrentPuzzle("daAcCaCAcCcaDA")
            #expect(problem.solvePart1() == 8)
        }

        @Test
        func removingC() throws {
            let problem = try CurrentPuzzle("dabAaBAaDA")
            #expect(problem.solvePart1() == 4)
        }

        @Test
        func removingD() throws {
            let problem = try CurrentPuzzle("abAcCaCBAcCcaA")
            #expect(problem.solvePart1() == 6)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 9238)
            #expect(problem.solvePart2() == 4052)
        }
    }
}
