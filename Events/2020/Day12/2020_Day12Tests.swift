import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day12

extension Year2020 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        private let example: Input = """
        F10
        N3
        F7
        R90
        F11
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 25)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 286)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 1106)
            #expect(try await problem.solvePart2() == 107_281)
        }
    }
}
