import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day11

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day11 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("abcdefgh")
            #expect(problem.solvePart1() == "abcdffaa")
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("ghijklmn")
            #expect(problem.solvePart1() == "ghjaabcc")
        }

        @Test
        func forbiddenLetters() throws {
            let problem = try CurrentPuzzle("hijklmmn")
            #expect(!problem.isValidPassword)
        }

        @Test
        func missingStraight() throws {
            let problem = try CurrentPuzzle("abbceffg")
            #expect(!problem.isValidPassword)
        }

        @Test
        func missingSecondPair() throws {
            let problem = try CurrentPuzzle("abbcegjk")
            #expect(!problem.isValidPassword)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("abcdefgh")
            #expect(problem.solvePart2() == "abcdffbb")
        }

        @Test
        func carriesIntoNextLetter() throws {
            let problem = try CurrentPuzzle("aaaaaaxx")
            #expect((0...4).map { problem.incremented(by: $0) } == ["aaaaaaxx", "aaaaaaxy", "aaaaaaxz", "aaaaaaya", "aaaaaayb"])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == "cqjxxyzz")
            #expect(problem.solvePart2() == "cqkaabcc")
        }
    }
}
