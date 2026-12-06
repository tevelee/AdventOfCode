import AoC_2017
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2017_Day8

extension Year2017 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        private let example: Input = """
        b inc 5 if a > 1
        a inc 1 if b < 5
        c dec -10 if a >= 1
        c inc -20 if c == 10
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 10)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 5075)
            #expect(try await problem.solvePart2() == 7310)
        }
    }
}
