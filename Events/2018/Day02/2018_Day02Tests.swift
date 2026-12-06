import AoC_2018
import Testing

private typealias CurrentPuzzle = AoC_2018_Day2

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day2 {
        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle("""
            abcdef
            bababc
            abbcde
            abcccd
            aabcdd
            abcdee
            ababab
            """)
            #expect(try await problem.solvePart1() == 12)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle("""
            abcde
            fghij
            klmno
            pqrst
            fguij
            axcye
            wvxyz
            """)
            #expect(try await problem.solvePart2() == "fgij")
        }

        @Test
        func neitherFrequency() async throws {
            let problem = CurrentPuzzle("abcdef")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 0)
            #expect(try await problem.countIDs(withLetterFrequency: 3) == 0)
        }

        @Test
        func bothFrequencies() async throws {
            let problem = CurrentPuzzle("bababc")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 1)
            #expect(try await problem.countIDs(withLetterFrequency: 3) == 1)
        }

        @Test
        func twoBs() async throws {
            let problem = CurrentPuzzle("abbcde")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 1)
            #expect(try await problem.countIDs(withLetterFrequency: 3) == 0)
        }

        @Test
        func threeCs() async throws {
            let problem = CurrentPuzzle("abcccd")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 0)
            #expect(try await problem.countIDs(withLetterFrequency: 3) == 1)
        }

        @Test
        func twoPairsCountOnce() async throws {
            let problem = CurrentPuzzle("aabcdd")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 1)
        }

        @Test
        func twoEs() async throws {
            let problem = CurrentPuzzle("abcdee")
            #expect(try await problem.countIDs(withLetterFrequency: 2) == 1)
        }

        @Test
        func twoTriplesCountOnce() async throws {
            let problem = CurrentPuzzle("ababab")
            #expect(try await problem.countIDs(withLetterFrequency: 3) == 1)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 6000)
            #expect(try await problem.solvePart2() == "pbykrmjmizwhxlqnasfgtycdv")
        }
    }
}
