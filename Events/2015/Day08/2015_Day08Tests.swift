import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day8

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        private let example: Input = #"""
        ""
        "abc"
        "aaa\"aaa"
        "\x27"
        """#

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 12)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 19)
        }

        @Test
        func part1_emptyString() async throws {
            let problem = CurrentPuzzle("\"\"")
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part1_plainString() async throws {
            let problem = CurrentPuzzle(#""abc""#)
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part1_escapedQuote() async throws {
            let problem = CurrentPuzzle(#""aaa\"aaa""#)
            #expect(try await problem.solvePart1() == 3)
        }

        @Test
        func part1_hexEscape() async throws {
            let problem = CurrentPuzzle(#""\x27""#)
            #expect(try await problem.solvePart1() == 5)
        }

        @Test
        func part2_emptyString() async throws {
            let problem = CurrentPuzzle("\"\"")
            #expect(try await problem.solvePart2() == 4)
        }

        @Test
        func part2_plainString() async throws {
            let problem = CurrentPuzzle(#""abc""#)
            #expect(try await problem.solvePart2() == 4)
        }

        @Test
        func part2_escapedQuote() async throws {
            let problem = CurrentPuzzle(#""aaa\"aaa""#)
            #expect(try await problem.solvePart2() == 6)
        }

        @Test
        func part2_hexEscape() async throws {
            let problem = CurrentPuzzle(#""\x27""#)
            #expect(try await problem.solvePart2() == 5)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 1371)
            #expect(try await problem.solvePart2() == 2117)
        }
    }
}
