import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day2

extension Year2022 {
    struct Day2 {
        private let example: Input = """
        A Y
        B X
        C Z
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 15)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 12)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 11_873)
            #expect(try await problem.solvePart2() == 12_014)
        }
    }
}
