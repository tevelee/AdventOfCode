import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day4

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day4 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("111111-111111")
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("223450-223450")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func part2_intro1() throws {
            let problem = try CurrentPuzzle("112233-112233")
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func part2_intro2() throws {
            let problem = try CurrentPuzzle("123444-123444")
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func noDouble() throws {
            let problem = try CurrentPuzzle("123789-123789")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func exactPairAfterLongRun() throws {
            let problem = try CurrentPuzzle("111122-111122")
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func pairInIncreasingPassword() throws {
            let problem = try CurrentPuzzle("122345-122345")
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func nondecreasingPassword() throws {
            let problem = try CurrentPuzzle("111123-111123")
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func strictlyIncreasingPassword() throws {
            let problem = try CurrentPuzzle("135679-135679")
            #expect(problem.solvePart1() == 0)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 475)
            #expect(problem.solvePart2() == 297)
        }
    }
}
