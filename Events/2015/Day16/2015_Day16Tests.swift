import AoC_2015
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2015_Day16

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day16 {
        private let candidates: Input = """
        Sue 1: cats: 7, trees: 3, cars: 2
        Sue 2: cats: 8, trees: 4, cars: 2
        """

        @Test
        func exactReadings() async throws {
            let problem = CurrentPuzzle(candidates)
            #expect(try await problem.solvePart1() == 1)
        }

        @Test
        func rangedReadings() async throws {
            let problem = CurrentPuzzle(candidates)
            #expect(try await problem.solvePart2() == 2)
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 213)
            #expect(try await problem.solvePart2() == 323)
        }
    }
}
