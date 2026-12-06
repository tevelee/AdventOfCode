import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day3

extension Year2021 {
    struct Day3 {
        private let example: Input = """
        00100
        11110
        10110
        10111
        10101
        01111
        00111
        11100
        10000
        11001
        00010
        01010
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 198)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 230)
        }

        @Test
        func ratingsKeepTheOnlyPresentBitThenBreakATie() async throws {
            let problem = CurrentPuzzle("10\n11")
            #expect(try await problem.solvePart2() == 6)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 3_277_364)
            #expect(try await problem.solvePart2() == 5_736_383)
        }
    }
}
