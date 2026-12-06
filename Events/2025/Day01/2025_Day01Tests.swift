import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day1

extension Year2025 {
    struct Day1 {
        private let example: Input = """
        L68
        L30
        R48
        L5
        R60
        L55
        L1
        L99
        R14
        L82
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 3)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 1147)
            #expect(try await problem.solvePart2() == 6789)
        }
    }
}
