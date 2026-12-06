import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day3

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day3 {
        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle("5 10 25")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle("""
            101 301 501
            102 302 502
            103 303 503
            201 401 601
            202 402 602
            203 403 603
            """)
            #expect(try await problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 993)
            #expect(try await problem.solvePart2() == 1849)
        }
    }
}
