import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day6

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day6 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("turn on 0,0 through 999,999")
            #expect(try await problem.solvePart1() == 1_000_000)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("toggle 0,0 through 999,0")
            #expect(try await problem.solvePart1() == 1000)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("turn on 0,0 through 0,0")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("toggle 0,0 through 999,999")
            #expect(try await problem.solvePart2() == 2_000_000)
        }

        @Test
        func part1_turnOffCenterSquare() async throws {
            let problem = CurrentPuzzle("""
            turn on 0,0 through 999,999
            turn off 499,499 through 500,500
            """)
            #expect(try await problem.solvePart1() == 999_996)
        }

        @Test
        func inclusiveCorners() async throws {
            let problem = CurrentPuzzle("turn on 0,0 through 2,2")
            #expect(try await problem.solvePart1() == 9)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 543_903)
            #expect(try await problem.solvePart2() == 14_687_245)
        }
    }
}
