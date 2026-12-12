import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day14

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day14 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart1(key: 64) == 22_728)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart2(key: 64) == 22_551)
        }

        @Test
        func firstKey() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart1(key: 1) == 39)
        }

        @Test
        func secondKey() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart1(key: 2) == 92)
        }

        @Test
        func firstStretchedKey() throws {
            let problem = try CurrentPuzzle("abc")
            #expect(problem.solvePart2(key: 1) == 10)
        }

        @Test
        func stretchedHash() throws {
            let problem = try CurrentPuzzle("abc")
            #expect([0, 1, 2, 2016].map { problem.hash(at: 0, extraRounds: $0) } == [
                "577571be4de9dcce85a041ba0410f29f", "eec80a0c92dc8a0777c619d9bb51e910",
                "16062ce768787384c81fe17a7a60c7e3", "a107ff634856bb300138cac6568c0f24",
            ])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(key: 64) == 18_626)
            #expect(problem.solvePart2(key: 64) == 20_092)
        }
    }
}
