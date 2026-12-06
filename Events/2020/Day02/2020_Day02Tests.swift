import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day2

extension Year2020 {
    struct Day2 {
        private let example: Input = """
        1-3 a: abcde
        1-3 b: cdefg
        2-9 c: ccccccccc
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 2)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func oneOccurrenceAtFirstPosition() async throws {
            let problem = CurrentPuzzle("1-3 a: abcde")
            #expect(try await problem.solvePart1() == 1)
            #expect(try await problem.solvePart2() == 1)
        }

        @Test
        func letterIsAbsent() async throws {
            let problem = CurrentPuzzle("1-3 b: cdefg")
            #expect(try await problem.solvePart1() == 0)
            #expect(try await problem.solvePart2() == 0)
        }

        @Test
        func letterAtBothPositions() async throws {
            let problem = CurrentPuzzle("2-9 c: ccccccccc")
            #expect(try await problem.solvePart1() == 1)
            #expect(try await problem.solvePart2() == 0)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 445)
            #expect(try await problem.solvePart2() == 491)
        }
    }
}
