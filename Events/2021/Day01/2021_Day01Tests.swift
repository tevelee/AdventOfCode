import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day1

extension Year2021 {
    struct Day1 {
        private let example: Input = """
        199
        200
        208
        210
        200
        207
        240
        269
        260
        263
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 7)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 5)
        }

        @Test
        func increasingWindowsWhenSecondDepthExceedsFourth() async throws {
            let problem = CurrentPuzzle("1\n4\n10\n3")
            #expect(try await problem.solvePart2_lazy() == 1)
            #expect(try await problem.solvePart2_imperative() == 1)
            #expect(try await problem.solvePart2_functional() == 1)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1_imperative() == 1448)
            #expect(try await problem.solvePart1() == 1448)
            #expect(try await problem.solvePart1_lazy() == 1448)
            #expect(try await problem.solvePart2_imperative() == 1471)
            #expect(try await problem.solvePart2() == 1471)
            #expect(try await problem.solvePart2_lazy() == 1471)
        }
    }
}
