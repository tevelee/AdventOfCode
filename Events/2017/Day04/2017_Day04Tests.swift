import AoC_2017
import Testing

private typealias CurrentPuzzle = AoC_2017_Day4

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day4 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("aa bb cc dd ee")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("aa bb cc dd aa")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("abcde xyz ecdab")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("a ab abc abd abf abj")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func differentWordLengths() async throws {
            let problem = CurrentPuzzle("aa bb cc dd aaa")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func unrelatedWords() async throws {
            let problem = CurrentPuzzle("abcde fghij")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func differentLetterCounts() async throws {
            let problem = CurrentPuzzle("iiii oiii ooii oooi oooo")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func matchingLetterCounts() async throws {
            let problem = CurrentPuzzle("oiii ioii iioi iiio")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 466)
            #expect(try await problem.solvePart2() == 251)
        }
    }
}
