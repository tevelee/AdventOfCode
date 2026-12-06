import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day3

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day3 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle(">")
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("^>v<")
            #expect(try await problem.solvePart1() == 4)
        }

        @Test
        func part1_intro3() async throws {
            let problem = CurrentPuzzle("^v^v^v^v^v")
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("^v")
            #expect(try await problem.solvePart2() == 3)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("^>v<")
            #expect(try await problem.solvePart2() == 3)
        }

        @Test
        func part2_intro3() async throws {
            let problem = CurrentPuzzle("^v^v^v^v^v")
            #expect(try await problem.solvePart2() == 11)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 2565)
            #expect(try await problem.solvePart2() == 2639)
        }
    }
}
