import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day5

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day5 {
        @Test
        func part1_intro1() async throws {
            let problem = CurrentPuzzle("ugknbfddgicrmopn")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func part1_intro2() async throws {
            let problem = CurrentPuzzle("aaa")
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func part1_intro3() async throws {
            let problem = CurrentPuzzle("jchzalrnumimnmhp")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part1_intro4() async throws {
            let problem = CurrentPuzzle("haegwjzuvuyypxyu")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part1_intro5() async throws {
            let problem = CurrentPuzzle("dvszwmarrgswjxmb")
            #expect(try await problem.solvePart1() == 0)
        }

        @Test
        func part2_intro1() async throws {
            let problem = CurrentPuzzle("qjhvhtzxzqqjkmpb")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func part2_intro2() async throws {
            let problem = CurrentPuzzle("xxyxx")
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func part2_intro3() async throws {
            let problem = CurrentPuzzle("uurcxstgmygtbstg")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func part2_intro4() async throws {
            let problem = CurrentPuzzle("ieodomkazucvgmuy")
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func threeAdjacentVowels() async throws {
            let problem = CurrentPuzzle("aei")
            #expect(try await problem.count(matching: .threeVowels) == 1)
        }

        @Test
        func separatedVowels() async throws {
            let problem = CurrentPuzzle("xazegov")
            #expect(try await problem.count(matching: .threeVowels) == 1)
        }

        @Test
        func allVowels() async throws {
            let problem = CurrentPuzzle("aeiouaeiouaeiou")
            #expect(try await problem.count(matching: .threeVowels) == 1)
        }

        @Test
        func loneDouble() async throws {
            let problem = CurrentPuzzle("xx")
            #expect(try await problem.count(matching: .doubleLetter) == 1)
        }

        @Test
        func embeddedDouble() async throws {
            let problem = CurrentPuzzle("abcdde")
            #expect(try await problem.count(matching: .doubleLetter) == 1)
        }

        @Test
        func manyDoubles() async throws {
            let problem = CurrentPuzzle("aabbccdd")
            #expect(try await problem.count(matching: .doubleLetter) == 1)
        }

        @Test
        func adjacentPairs() async throws {
            let problem = CurrentPuzzle("xyxy")
            #expect(try await problem.count(matching: .repeatedPair) == 1)
        }

        @Test
        func separatedPairs() async throws {
            let problem = CurrentPuzzle("aabcdefgaa")
            #expect(try await problem.count(matching: .repeatedPair) == 1)
        }

        @Test
        func overlappingPairs() async throws {
            let problem = CurrentPuzzle("aaa")
            #expect(try await problem.count(matching: .repeatedPair) == 0)
            #expect(try await problem.count(matching: .repeatWithGap) == 1)
        }

        @Test
        func oneLetterBetweenRepeats() async throws {
            let problem = CurrentPuzzle("xyx")
            #expect(try await problem.count(matching: .repeatWithGap) == 1)
        }

        @Test
        func embeddedRepeat() async throws {
            let problem = CurrentPuzzle("abcdefeghi")
            #expect(try await problem.count(matching: .repeatWithGap) == 1)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 238)
            #expect(try await problem.solvePart2() == 69)
        }
    }
}
