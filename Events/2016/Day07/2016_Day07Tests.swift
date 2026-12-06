import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day7

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day7 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("abba[mnop]qrst")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("abcd[bddb]xyyx")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("aba[bab]xyz")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("xyx[xyx]xyx")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func fourIdenticalCharacters() async throws {
            let problem = CurrentPuzzle("aaaa[qwer]tyui")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func embeddedABBA() async throws {
            let problem = CurrentPuzzle("ioxxoj[asdfgh]zxcvbn")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func correspondingBAB() async throws {
            let problem = CurrentPuzzle("aaa[kek]eke")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func overlappingABA() async throws {
            let problem = CurrentPuzzle("zazbz[bzb]cdb")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 118)
            #expect(try await problem.solvePart2() == 260)
        }
    }
}
