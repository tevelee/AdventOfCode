import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day2

extension Year2021 {
    struct Day2 {
        private let example: Input = """
        forward 5
        down 5
        forward 8
        up 3
        down 8
        forward 2
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 150)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 900)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 2_187_380)
            #expect(try await problem.solvePart2() == 2_086_357_770)
        }
    }
}
