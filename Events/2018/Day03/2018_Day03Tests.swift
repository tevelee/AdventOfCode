import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day3

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day3 {
        private let example: Input = """
        #1 @ 1,3: 4x4
        #2 @ 3,1: 4x4
        #3 @ 5,5: 2x2
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 4)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 3)
        }

        @Test
        func singleRectangularClaim() async throws {
            let problem = CurrentPuzzle("#123 @ 3,2: 5x4")
            #expect(try await problem.solvePart2() == 123)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 116_920)
            #expect(try await problem.solvePart2() == 382)
        }
    }
}
