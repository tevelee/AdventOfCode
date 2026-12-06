import AoC_2025
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2025_Day3

extension Year2025 {
    struct Day3 {
        private let example: Input = """
        987654321111111
        811111111111119
        234234234234278
        818181911112111
        """
        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 357)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 3121910778619)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 17_100)
            #expect(try await problem.solvePart2() == 170_418_192_256_861)
        }
    }
}
